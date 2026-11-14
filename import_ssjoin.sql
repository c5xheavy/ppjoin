\set ON_ERROR_STOP

DROP TABLE IF EXISTS ssjoin;
DROP TABLE IF EXISTS ssjoinsplit;

CREATE TABLE ssjoin (
    id SERIAL,
    raw TEXT
);

\copy ssjoin(raw) FROM 'enron.format.query.result.txt'

SELECT least(regexp_substr(raw, '[0-9]+')::integer, regexp_substr(raw, '[0-9]+', 1, 2)::integer) + 1 r_id,
       greatest(regexp_substr(raw, '[0-9]+')::integer, regexp_substr(raw, '[0-9]+', 1, 2)::integer) + 1 s_id
INTO ssjoinsplit
FROM ssjoin
ORDER BY r_id, s_id;

DO $$
BEGIN
ASSERT (SELECT count(*) from naive_native_sql_similarity_join) = (SELECT count(*) FROM ssjoinsplit);
ASSERT NOT EXISTS (SELECT * FROM naive_native_sql_similarity_join EXCEPT SELECT * FROM ssjoinsplit);
ASSERT NOT EXISTS (SELECT * FROM ssjoinsplit EXCEPT SELECT * FROM naive_native_sql_similarity_join);
END$$;
