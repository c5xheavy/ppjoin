# PPJOIN

## Build

```bash
sudo ./deps.sh
./build.sh
```

## Setup

```bash
./setup.sh
```

## Start

```bash
./start.sh
```

## Stop

```bash
./stop.sh
```

## Build ssjoin

```bash
./build_ssjoin.sh
```

## Fetch ssjoin scripts

```bash
./fetch_ssjoin_scripts.sh
```

## Fetch enron dataset

```bash
./fetch_enron.sh
```

## Load enron dataset

```bash
build-debug-prefix/bin/psql -p 5432 -d postgres -f load_enron.sql
build-release-prefix/bin/psql -p 5433 -d postgres -f load_enron.sql
```

## Load enron query dataset

```bash
build-debug-prefix/bin/psql -p 5432 -d postgres -f load_enron_query.sql
build-release-prefix/bin/psql -p 5433 -d postgres -f load_enron_query.sql
```

## Run naive native sql similarity join on enron query dataset with `0.8` threshold

```bash
build-debug-prefix/bin/psql -p 5432 -d postgres -f naive_native_sql_similarity_join.sql
build-release-prefix/bin/psql -p 5433 -d postgres -f naive_native_sql_similarity_join.sql
```

## Run ssjoin on enron query dataset with `0.8` threshold

`0.7999999` threshold instead of `0.8` because of rounding

```bash
ssjoin-0.6/build/set_sim_join --algorithm ppjoin --threshold 0.7999999 --input datasets/enron/enron.format.query --whitespace --result enron.format.query.result.txt
```

## Import ssjoin result on enron query dataset and compare with naive native sql

```bash
build-debug-prefix/bin/psql -p 5432 -d postgres -f import_ssjoin.sql
build-release-prefix/bin/psql -p 5433 -d postgres -f import_ssjoin.sql
```

## Run naive intarray similarity join on enron query dataset with `0.8` threshold

```bash
build-debug-prefix/bin/psql -p 5432 -d postgres -f naive_intarray_similarity_join.sql
build-release-prefix/bin/psql -p 5433 -d postgres -f naive_intarray_similarity_join.sql
```

## Import ssjoin result on enron query dataset and compare with naive intarray

```bash
build-debug-prefix/bin/psql -p 5432 -d postgres -f compare_ssjoin_with_intarray.sql
build-release-prefix/bin/psql -p 5433 -d postgres -f compare_ssjoin_with_intarray.sql
```
