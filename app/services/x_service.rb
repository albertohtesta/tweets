require 'oauth/consumer'
require 'json'

class XService
  def post_tweet(text)
    consumer = OAuth::Consumer.new(
      Rails.application.credentials.x_consumer_key,
      Rails.application.credentials.x_consumer_secret,
      site: 'https://api.x.com',
      authorize_path: '/oauth/authorize',
      access_token_path: '/oauth/access_token',
      http_method: :post
    )

    access_token = OAuth::AccessToken.new(
      consumer,
      Rails.application.credentials.x_access_token,
      Rails.application.credentials.x_access_token_secret
    )

    # X API v2 endpoint for creating a post (tweet)
    url = 'https://api.x.com/2/tweets'
    
    # The request body is JSON
    body = { text: text }.to_json

    # Make the POST request with the access token and correct headers
    response = access_token.request(:post, url, body, { 'Content-Type' => 'application/json' })

    if response.code == '201' # HTTP Status for "Created"
      puts "Tweet successful: #{JSON.parse(response.body)}"
      return true
    else
      puts "Tweet failed: #{response.body}"
      return false
    end
  end
end
