-- PANCHITA TAMBIÉN A 60 DÍAS
--
-- Igual que OSAKA y LA MAR (`osaka_lamar_60_dias_y_editar_notas_credito`):
-- Panchita, el otro local del mismo RUT que La Mar, cobra a 60 días. Con
-- `plazo_fijo` el vencimiento de cada factura es siempre emisión + 60, diga lo
-- que diga Bsale. Aplicar después de esa migración: ella deja el recálculo sin
-- tocar las notas de crédito.

-- El trigger `customers_plazo_recalcula` recalcula sus facturas al cambiar el
-- plazo o la marca.
update public.customers
   set payment_terms_days = 60, plazo_fijo = true
 where upper(trim(name)) = 'PANCHITA';

-- Por si ya estaba en 60 y marcado (el trigger no corre si no cambió nada).
select public.recalcular_vencimientos_cliente(id)
  from public.customers
 where upper(trim(name)) = 'PANCHITA';
