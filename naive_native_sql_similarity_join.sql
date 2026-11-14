\set ON_ERROR_STOP

DROP TABLE IF EXISTS naive_native_sql_similarity_join;

EXPLAIN (ANALYZE, BUFFERS, TIMING OFF)
SELECT r.id AS r_id, s.id AS s_id
INTO naive_native_sql_similarity_join
FROM enron_toks r
JOIN enron_toks s
ON r.id < s.id AND (
    SELECT count(*)::double precision / (cardinality(r.toks) + cardinality(s.toks) - count(*))::double precision >= 0.8
    FROM unnest(r.toks) unnest_r
    JOIN unnest(s.toks) unnest_s
    ON unnest_r = unnest_s
);
