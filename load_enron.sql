\set ON_ERROR_STOP
\timing on

DROP TABLE IF EXISTS enron_raw;
DROP TABLE IF EXISTS enron_words;
DROP TABLE IF EXISTS enron_dict;
DROP TABLE IF EXISTS enron_toks;

CREATE TABLE enron_raw (
    id SERIAL,
    raw TEXT
);

\copy enron_raw(raw) FROM 'datasets/enron/enron.format'

SELECT id, string_to_array(raw, ' ') AS words
INTO enron_words
FROM enron_raw;

ALTER TABLE enron_words
ADD PRIMARY KEY (id);

SELECT (row_number() OVER (ORDER BY count(*), tok))::integer AS id, tok, count(*)
INTO enron_dict
FROM (
    SELECT unnest(words) AS tok
    FROM enron_words
)
GROUP BY tok;

ALTER TABLE enron_dict
ADD PRIMARY KEY (id);

CREATE UNIQUE INDEX tok_md5_index
ON enron_dict(md5(tok));

SELECT id, coalesce(nonempty.toks, '{}') AS toks
INTO enron_toks
FROM enron_words
LEFT JOIN (
    SELECT pairs.id AS id, array_agg(enron_dict.id ORDER BY enron_dict.id) AS toks
    FROM (SELECT id, unnest(words) AS tok FROM enron_words) pairs
    JOIN enron_dict
    USING (tok)
    GROUP BY pairs.id
) nonempty
USING (id);

ALTER TABLE enron_toks
ADD PRIMARY KEY (id);

DO $$
BEGIN
ASSERT (SELECT count(*) FROM enron_raw) = 517431;
ASSERT (SELECT count(*) FROM enron_words) = 517431;
ASSERT (SELECT count(*) FROM enron_dict) = 1113220;
ASSERT (SELECT count(*) FROM enron_toks) = 517431;
ASSERT NOT EXISTS (SELECT id FROM enron_words EXCEPT SELECT id FROM enron_toks);
ASSERT (SELECT count(*) AS cardinality FROM enron_toks WHERE cardinality(toks) = 0) = 9;
ASSERT (SELECT array_agg(id ORDER BY id) FROM enron_toks WHERE cardinality(toks) = 0) = '{274400,274712,274821,276522,276596,276633,277560,277873,277982}';
ASSERT (SELECT count(*) FROM enron_words JOIN enron_toks USING (id) WHERE cardinality(words) <> cardinality(toks)) = 0;
ASSERT (SELECT count(*) FROM enron_toks WHERE toks <> (SELECT array_agg(DISTINCT unnest ORDER BY unnest) FROM unnest(toks))) = 0;
ASSERT (SELECT sum(count) FROM enron_dict) = 69114932;
ASSERT (SELECT count(*) = count(DISTINCT tok) FROM enron_dict);
ASSERT (SELECT max(id) = count(*) FROM enron_dict);
ASSERT (SELECT count FROM enron_dict WHERE id = 1) = 1;
END$$;
