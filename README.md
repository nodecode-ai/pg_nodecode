# pg_nodecode

Ask [Nodecode Cyber v1](https://nodecode.ai/docs/cyber) from SQL.

Cyber v1 is an abliterated DeepSeek V4.1 Flash 1214 with 1M tokens of
context, served by Foresight Labs in the Netherlands with memory-only zero
data retention.

```sql
CREATE EXTENSION http;
CREATE EXTENSION nodecode;

SELECT nodecode_ask('Explain this query plan.', 'sk-nc-...');
```

The API key comes from https://nodecode.ai/account/keys. See
[doc/nodecode.md](doc/nodecode.md) for the details.

## License

MIT.
