require "test_helper"

class PublishToTelegramServiceTest < ActiveSupport::TestCase
  FakeApi = Struct.new(:sent) do
    def send_message(**args)
      sent << args
    end
  end
  FakeClient = Struct.new(:api)

  setup do
    @article = Article.create!(title: "Тестовий пост", body: "Текст тестового поста для Telegram")
    @api = FakeApi.new([])
  end

  test "sends message with title and link to the channel" do
    result = PublishToTelegramService.new(@article, client: FakeClient.new(@api), channel_id: "@test").call

    assert result
    assert_equal 1, @api.sent.size
    assert_equal "@test", @api.sent.first[:chat_id]
    assert_includes @api.sent.first[:text], "Тестовий пост"
    assert_includes @api.sent.first[:text], "/articles/#{@article.id}"
  end

  test "does nothing when bot is not configured" do
    assert_not PublishToTelegramService.new(@article, client: nil, channel_id: nil).call
  end
end
