# frozen_string_literal: true

require 'webmock/rspec'
require 'feed'
require 'uri'

RSpec.describe 'Feed' do
  context 'when a user parses a feed' do
    before do
      stub_request(:get, 'https://www.positive.news/rss')
        .with(
          headers: {
            'Accept' => '*/*',
            'Accept-Encoding' => 'gzip;q=1.0,deflate;q=0.6,identity;q=0.3',
            'User-Agent' => 'Ruby'
          }
        )
        .to_return(status: 200, body: File.read('spec/feed.xml'), headers: {})
    end

    let(:feed) { Feed.new('https://www.positive.news/rss') }

    it 'returns the title of the channel' do
      expect(feed.get_feed_title).to eq('Positive News') # calling the method on the feed value
    end

    it 'returns the link of the channel' do
      expect(feed.get_link).to eq('https://www.positive.news/')
    end

    it 'returns the description of the channel' do
      expect(feed.get_description).to eq('Good journalism about good things')
    end
  end
end
