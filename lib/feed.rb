# frozen_string_literal: true

require 'rss'

class Feed
  def initialize(url)
    @feed = RSS::Parser.parse(url)
  end

  def get_feed_title
    @feed.channel.title
  end

  def get_description
    @feed.channel.description
  end

  def get_link
    @feed.channel.link
  end

  def parse_feed_items
    @feed.items.each do |item|
      puts "Post title: #{item.title}"
      puts "Summary: #{item.description}"
      puts "Link: #{item.link}"
      puts '-' * 135
    end
  end

  def count
    Feed.new.items.count.positive?
  end
end

# Running the programme
# reader = Feed.new(url)
reader = Feed.new('https://www.positive.news/rss')
# puts reader.get_feed_information
puts reader.parse_feed_items
