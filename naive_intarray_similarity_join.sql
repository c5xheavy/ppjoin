\set ON_ERROR_STOP

DROP SCHEMA IF EXISTS intarray CASCADE;
DROP TABLE IF EXISTS naive_intarray_similarity_join;

CREATE SCHEMA intarray;
CREATE EXTENSION intarray SCHEMA intarray;
SET search_path to public,intarray;

EXPLAIN (ANALYZE, BUFFERS, TIMING OFF)
SELECT r.id AS r_id, s.id AS s_id
INTO naive_intarray_similarity_join
FROM enron_toks r
JOIN enron_toks s
ON r.id < s.id AND icount(r.toks & s.toks)::double precision / (icount(r.toks) + icount(s.toks) - icount(r.toks & s.toks))::double precision >= 0.8;
