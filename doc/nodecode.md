# nodecode

Ask [Nodecode Cyber v1](https://nodecode.ai/docs/cyber) from SQL.

Cyber v1 is an abliterated DeepSeek V4.1 Flash 1214 with 1M tokens of
context, served by Foresight Labs in the Netherlands with memory-only zero
data retention.

## Installation

The extension needs the [http](https://pgxn.org/dist/http/) extension
(pgsql-http) for the HTTP call:

```sql
CREATE EXTENSION http;
CREATE EXTENSION nodecode;
```

## Usage

```sql
SELECT nodecode_ask(
    'Explain why a sequential scan was chosen over an index scan.',
    'sk-nc-...'            -- API key from https://nodecode.ai/account/keys
);
```

`nodecode_ask(prompt, api_key, model DEFAULT 'nodecode-cyber-v1',
max_tokens DEFAULT 1024)` posts the prompt as a single user message to
`https://api.nodecode.ai/v1/chat/completions` and returns
`choices[0].message.content`.

## License

MIT.
