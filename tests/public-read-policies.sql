-- Read-only regression tests against the installed policies.
-- Each result must be true. No member data or fixtures are changed.
WITH cases(table_name, role_name, sample, expected) AS (
  VALUES
    ('quiz_questions', 'anon', 'true', true),
    ('quiz_questions', 'anon', 'false', false),
    ('quiz_questions', 'authenticated', 'true', true),
    ('quiz_questions', 'authenticated', 'false', false),
    ('service_departures', 'anon', 'open', true),
    ('service_departures', 'anon', 'closed', true),
    ('service_departures', 'anon', 'cancelled', false),
    ('service_departures', 'anon', 'draft', false),
    ('service_departures', 'authenticated', 'open', true),
    ('service_departures', 'authenticated', 'closed', true),
    ('service_departures', 'authenticated', 'cancelled', false),
    ('service_departures', 'authenticated', 'draft', false)
), checks AS (
  SELECT c.*, p.qual,
    query_to_xml(
      format('SELECT (%s) IS TRUE AS allowed FROM (VALUES (%L::%s)) AS sample(%I)',
        p.qual, c.sample,
        CASE WHEN c.table_name = 'quiz_questions' THEN 'boolean' ELSE 'text' END,
        CASE WHEN c.table_name = 'quiz_questions' THEN 'is_active' ELSE 'status' END),
      false, true, '') AS result
  FROM cases c
  LEFT JOIN pg_policies p ON p.schemaname = 'public'
    AND p.tablename = c.table_name AND p.cmd = 'SELECT'
    AND p.roles = ARRAY[c.role_name]::name[]
)
SELECT table_name, role_name, sample,
  qual IS NOT NULL AND
    ((xpath('/row/allowed/text()', result))[1]::text::boolean = expected) AS passed
FROM checks;

-- Administrators retain a full read path; public access stays conditional.
SELECT tablename,
  count(*) = 2
    AND bool_and(qual <> 'true')
    AND bool_or(roles = ARRAY['authenticated']::name[]
      AND qual LIKE '%has_role%admin%')
    AND bool_or(roles = ARRAY['anon']::name[]
      AND qual NOT LIKE '%has_role%') AS passed
FROM pg_policies
WHERE schemaname = 'public' AND cmd = 'SELECT'
  AND tablename IN ('quiz_questions', 'service_departures')
GROUP BY tablename;