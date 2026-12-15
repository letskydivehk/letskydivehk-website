ALTER POLICY "Quiz questions are publicly viewable"
ON public.quiz_questions TO anon, authenticated
USING (is_active = true);

CREATE POLICY "Admins can read all quiz questions"
ON public.quiz_questions FOR SELECT TO authenticated
USING (public.has_role(auth.uid(), 'admin'::public.app_role));

ALTER POLICY "Departures are viewable by everyone"
ON public.service_departures TO anon, authenticated
USING (status IN ('open', 'closed'));

CREATE POLICY "Admins can read all departures"
ON public.service_departures FOR SELECT TO authenticated
USING (public.has_role(auth.uid(), 'admin'::public.app_role));