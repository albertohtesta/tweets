class MainController < ApplicationController
  def index
  end
  
  def create
    tweet_text = "Hello X from Ruby on Rails! #{Time.now}"
    XService.new.post_tweet(tweet_text)
    redirect_to root_path, notice: 'Tweet sent!'
  end
end