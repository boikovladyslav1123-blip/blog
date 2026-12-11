# Telegram-бот для публікації нових постів у канал.
# Токен видає @BotFather, ID каналу має вигляд @назва_каналу.
# Значення беруться зі змінних середовища (файл .env, див. .env.example).
TELEGRAM_BOT_TOKEN = ENV["TELEGRAM_BOT_TOKEN"]
TELEGRAM_CHANNEL_ID = ENV["TELEGRAM_CHANNEL_ID"]

TELEGRAM_BOT = TELEGRAM_BOT_TOKEN.present? ? Telegram::Bot::Client.new(TELEGRAM_BOT_TOKEN) : nil
