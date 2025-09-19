--
-- Function script boolean_function_sample
--
DROP FUNCTION data_tools.boolean_func(CHARACTER VARYING);
CREATE OR REPLACE FUNCTION data_tools.boolean_function_sample(p_patnum CHARACTER VARYING)
RETURNS boolean LANGUAGE plpgsql STABLE AS $$
DECLARE data_found boolean;
BEGIN
SELECT EXISTS (
        select 1
        from core.pp
        where patnum = p_patnum
    ) INTO data_found;
RETURN data_found;
END;
