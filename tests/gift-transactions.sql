-- Dedicated test database only. All fixture data and mutations roll back.
BEGIN;
SELECT pg_advisory_xact_lock(8301130);
DO $$
DECLARE
 learner text:=repeat(md5(gen_random_uuid()::text),2);
 teacher_session text:=repeat(md5(gen_random_uuid()::text),2);
 slot text; result jsonb; old_key text:=gen_random_uuid()::text;
 first_key text:=gen_random_uuid()::text; second_key text:=gen_random_uuid()::text;
 original_balance integer; original_stock integer;
BEGIN
 INSERT INTO public.spark_sessions VALUES(learner,'student-02',now()+interval '5 minutes'),(teacher_session,'teacher-01',now()+interval '5 minutes');
 result:=public.spark_api(learner,'{"action":"read"}'::jsonb);
 SELECT v->>'slot' INTO slot FROM jsonb_array_elements(result->'slots') v WHERE (v->>'remaining')::integer>0 LIMIT 1;
 ASSERT slot IS NOT NULL,'An available test pickup slot is required';
 SELECT balance INTO original_balance FROM public.spark_students WHERE id='student-02';
 SELECT stock INTO original_stock FROM public.spark_gifts WHERE id='pencil';
 -- Simulate a booking made before this gift was archived.
 INSERT INTO public.spark_redemptions(id,student_id,gift_id,cost,slot) VALUES(old_key,'student-02','pencil',30,slot);
 UPDATE public.spark_students SET balance=balance-30 WHERE id='student-02';
 UPDATE public.spark_gifts SET stock=stock-1 WHERE id='pencil';
 result:=public.spark_api(teacher_session,jsonb_build_object('action','cancel','id',old_key));
 ASSERT NOT(result ? 'error'),'Archived gift booking can still be cancelled';
 ASSERT (SELECT balance=original_balance FROM public.spark_students WHERE id='student-02'),'Archived gift cancellation refunds its original price';
 ASSERT (SELECT stock=original_stock AND NOT active FROM public.spark_gifts WHERE id='pencil'),'Refund keeps an archived gift off the shop';
 INSERT INTO public.spark_gifts(id,profile,cost,stock,active,sort_order) VALUES('__inventory_fixture','{"id":"__inventory_fixture","zh":"測試","en":"Test"}',1,1,true,999);
 result:=public.spark_api(learner,jsonb_build_object('action','redeem','giftId','__inventory_fixture','slot',slot,'requestId',first_key));
 ASSERT NOT(result ? 'error'),'Finite stock can be redeemed';
 ASSERT (SELECT stock=0 FROM public.spark_gifts WHERE id='__inventory_fixture'),'Finite stock decrements to zero';
 result:=public.spark_api(learner,jsonb_build_object('action','redeem','giftId','__inventory_fixture','slot',slot,'requestId',second_key));
 ASSERT result->>'error'='OUT_OF_STOCK','Zero finite stock blocks a second redemption';
 result:=public.spark_api(learner,jsonb_build_object('action','cancel','id',first_key));
 ASSERT (SELECT stock=1 FROM public.spark_gifts WHERE id='__inventory_fixture'),'Cancellation restores finite stock';
 UPDATE public.spark_students SET balance=450 WHERE id='student-02';
 result:=public.spark_api(learner,jsonb_build_object('action','redeem','giftId','teacher-lunch','friendCount',1,'slot',slot,'requestId',gen_random_uuid()::text));
 ASSERT result->>'error'='INSUFFICIENT_POINTS','450 points cannot pay the 550-point friend option';
 ASSERT (SELECT balance=450 FROM public.spark_students WHERE id='student-02'),'Rejected friend option leaves the balance unchanged';
 result:=public.spark_api(learner,jsonb_build_object('action','redeem','giftId','teacher-lunch','friendCount',0,'slot',slot,'requestId',gen_random_uuid()::text));
 ASSERT NOT(result ? 'error'),'The same balance can redeem lunch alone';
 ASSERT (SELECT balance=50 FROM public.spark_students WHERE id='student-02'),'Lunch alone costs exactly 400';
END;
$$;
ROLLBACK;
SELECT 'Archived cancellation, finite stock and lunch option affordability checks passed; all fixtures rolled back.' AS verification;
