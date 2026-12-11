# Сервіс-об'єкт: надсилає повідомлення про новий пост у Telegram-канал.
#
#   PublishToTelegramService.new(article).call
#
# Повертає true, якщо повідомлення надіслано, і false, якщо ні
# (бот не налаштований або Telegram повернув помилку).
class PublishToTelegramService
  include Rails.application.routes.url_helpers

  BODY_LIMIT = 300

  def initialize(article, client: TELEGRAM_BOT, channel_id: TELEGRAM_CHANNEL_ID)
    @article = article
    @client = client
    @channel_id = channel_id
  end

  def call
    unless configured?
      Rails.logger.warn("[Telegram] Бот не налаштований: задайте TELEGRAM_BOT_TOKEN і TELEGRAM_CHANNEL_ID")
      return false
    end

    @client.api.send_message(chat_id: @channel_id, text: message, parse_mode: "HTML")
    Rails.logger.info("[Telegram] Пост ##{@article.id} опубліковано в #{@channel_id}")
    true
  rescue Telegram::Bot::Exceptions::ResponseError => e
    Rails.logger.error("[Telegram] Не вдалося надіслати повідомлення: #{e.message}")
    false
  rescue StandardError => e
    Rails.logger.error("[Telegram] Помилка з'єднання: #{e.class}: #{e.message}")
    false
  end

  def message
    <<~TEXT
      📝 <b>Новий пост у блозі!</b>

      <b>#{escape(@article.title)}</b>

      #{escape(@article.body.truncate(BODY_LIMIT))}

      <a href="#{article_url(@article, host: app_host)}">Читати повністю</a>
    TEXT
  end

  private

  def configured?
    @client.present? && @channel_id.present?
  end

  def escape(text)
    ERB::Util.html_escape(text.to_s)
  end

  def app_host
    ENV.fetch("APP_HOST", "localhost:3000")
  end
end
