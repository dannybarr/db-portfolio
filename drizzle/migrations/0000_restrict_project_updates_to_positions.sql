REVOKE UPDATE ON public.projects FROM anon, authenticated;
GRANT UPDATE (position_x, position_y) ON public.projects TO anon, authenticated;
DROP POLICY IF EXISTS "Anyone can rearrange the desktop" ON public.projects;
CREATE POLICY "Anyone can rearrange the desktop" ON public.projects FOR UPDATE TO anon, authenticated
USING (id BETWEEN 1 AND 20)
WITH CHECK (id BETWEEN 1 AND 20
  AND (position_x IS NULL OR position_x BETWEEN -10000 AND 10000)
  AND (position_y IS NULL OR position_y BETWEEN -10000 AND 10000));