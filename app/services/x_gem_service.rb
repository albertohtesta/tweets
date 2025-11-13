require 'twitter-api-v2'

class XGemService
  def post_tweet(text)
    client = TwitterApiV2::Client.new(
      consumer_key: Rails.application.credentials.x_consumer_key,
      consumer_secret: Rails.application.credentials.x_consumer_secret,
      access_token: Rails.application.credentials.x_access_token,
      access_token_secret: Rails.application.credentials.x_access_token_secret
    )

    # This gem handles the OAuth signing and JSON formatting
    response = client.post_tweet(text: text)

    if response.success?
      puts "Tweet successful: #{response.data}"
      return true
    else
      puts "Tweet failed: #{response.error}"
      return false
    end
  end
end
