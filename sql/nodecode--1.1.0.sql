-- nodecode: ask Nodecode Cyber v1 from SQL
--
-- Cyber v1 is an abliterated DeepSeek V4.1 Flash 1214 with 1M tokens of
-- context, served by Foresight Labs in the Netherlands with memory-only
-- zero data retention. See https://nodecode.ai/docs/cyber
--
-- The HTTP call goes through the http extension (pgsql-http), which
-- provides the http() function, the http_request type and http_headers().

CREATE FUNCTION nodecode_ask(
    prompt text,
    api_key text,
    model text DEFAULT 'nodecode-cyber-v1',
    max_tokens integer DEFAULT 1024
)
RETURNS text
LANGUAGE plpgsql VOLATILE
-- pgsql-http gives up after 5 seconds unless told otherwise; a long answer takes longer
SET http.timeout_msec = '120000'
AS $$
DECLARE
    r http_response;
    reason text;
BEGIN
    r := http(ROW(
        'POST'::http_method,
        'https://api.nodecode.ai/v1/chat/completions',
        http_headers('Authorization', 'Bearer ' || api_key),
        'application/json',
        json_build_object(
            'model', model,
            'messages', json_build_array(
                json_build_object('role', 'user', 'content', prompt)
            ),
            'max_tokens', max_tokens
        )::text
    )::http_request);

    IF r.status <> 200 THEN
        BEGIN
            reason := r.content::jsonb -> 'error' ->> 'message';
        EXCEPTION WHEN invalid_text_representation THEN
            reason := NULL;
        END;
        RAISE EXCEPTION 'Nodecode API answered %: %', r.status, coalesce(reason, 'no reason given');
    END IF;

    RETURN r.content::jsonb -> 'choices' -> 0 -> 'message' ->> 'content';
END;
$$;

COMMENT ON FUNCTION nodecode_ask(text, text, text, integer) IS
    'Ask Nodecode Cyber v1 a prompt and return the answer text';
