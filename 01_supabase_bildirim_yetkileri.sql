-- ALISIN V4: yalnızca sunucu (service_role) için eksik tablo izinlerini tamamla.
-- Mevcut verileri, RLS politikalarını veya kullanıcı izinlerini değiştirmez.
GRANT USAGE ON SCHEMA public TO service_role;
GRANT SELECT, UPDATE ON TABLE public.tasks TO service_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.push_subscriptions TO service_role;
-- RLS açık kalmalıdır.
