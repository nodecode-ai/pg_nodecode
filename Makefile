EXTENSION = nodecode
DATA = sql/nodecode--1.0.0.sql
DOCS = README.md doc/nodecode.md

PG_CONFIG = pg_config
PGXS := $(shell $(PG_CONFIG) --pgxs)
include $(PGXS)
