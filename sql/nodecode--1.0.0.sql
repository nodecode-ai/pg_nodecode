-- nodecode: ask Nodecode Cyber v1 from SQL
--
-- Cyber v1 is an abliterated DeepSeek V4.1 Flash 1214 with 1M tokens of
-- context, served by Foresight Labs in the Netherlands with memory-only
-- zero data retention. See https://nodecode.ai/docs/cyber
--
-- The HTTP call goes through the http extension (pgsql-http).

CREATE FUNCTION nodecode_ask(
    prompt text,
    api_key text,
    model text DEFAULT 'nodecode-cyber-v1',
    max_tokens integer DEFAULT 1024
)
RETURNS text
AS $$
    SELECT (r).content::jsonb -> 'choices' -> 0 -> 'message' ->> 'content'
    FROM (
        SELECT http_post(
            'https://api.nodecode.ai/v1/chat/completions',
            'application/json',
            json_build_object(
                'model', model,
                'messages', json_build_array(
                    json_build_object('role', 'user', 'content', prompt)
                ),
                'max_tokens', max_tokens
            )::text,
            ARRAY[http_header('Authorization', 'Bearer ' || api_key)]
        ) AS r
    ) AS s;
$$ LANGUAGE sql VOLATILE;

COMMENT ON FUNCTION nodecode_ask(text, text, text, integer) IS
    'Ask Nodecode Cyber v1 a prompt and return the answer text';
