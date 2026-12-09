CREATE TABLE IF NOT EXISTS public.telegram_messages (
  id SERIAL PRIMARY KEY,
  chat_id BIGINT NOT NULL,
  username TEXT,
  user_message TEXT,
  bot_reply TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.n8n_chat_histories (
  id SERIAL PRIMARY KEY,
  session_id VARCHAR(255) NOT NULL,
  message JSONB NOT NULL
);