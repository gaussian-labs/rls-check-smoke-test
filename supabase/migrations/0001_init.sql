CREATE TABLE public.invoices (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL,
  amount integer NOT NULL
);
ALTER TABLE public.invoices ENABLE ROW LEVEL SECURITY;
CREATE POLICY inv_bad ON public.invoices FOR ALL USING (true) WITH CHECK (true);
CREATE VIEW public.invoices_summary AS SELECT id, amount FROM public.invoices;
