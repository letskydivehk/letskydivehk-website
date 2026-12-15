ALTER POLICY "Quiz questions are publicly viewable"
ON public.quiz_questions TO anon USING (is_active = true);
ALTER POLICY "Admins can read all quiz questions"
ON public.quiz_questions TO authenticated
USING (is_active = true OR (SELECT public.has_role((SELECT auth.uid()), 'admin'::public.app_role)));
ALTER POLICY "Departures are viewable by everyone"
ON public.service_departures TO anon USING (status IN ('open', 'closed'));
ALTER POLICY "Admins can read all departures"
ON public.service_departures TO authenticated
USING (status IN ('open', 'closed') OR (SELECT public.has_role((SELECT auth.uid()), 'admin'::public.app_role)));