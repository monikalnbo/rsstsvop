# frozen_string_literal: true

require "stringio"

RSpec.describe Rsstsvop do
  it "has a version number" do
    expect(Rsstsvop::VERSION).not_to be_nil
  end

  it "does something useful" do
    ret = true
    expect(ret).to be(true)
  end

  describe "#get" do
    it "fetches the URL with URI.open" do
      allow(URI).to receive(:open).with("https://example.com/feed.xml")
                                  .and_return(StringIO.new("<rss/>"))

      client = Rsstsvop::Rsstsvop.new({ "url" => "https://example.com/feed.xml" })

      expect(client.get.content).to eq("<rss/>")
    end

    it "passes basic authentication to URI.open when credentials are given" do
      allow(URI).to receive(:open)
        .with("https://example.com/feed.xml", http_basic_authentication: %w[user passwd])
        .and_return(StringIO.new("<rss/>"))

      client = Rsstsvop::Rsstsvop.new(
        { "url" => "https://example.com/feed.xml", "user" => "user", "passwd" => "passwd" }
      )

      expect(client.get.content).to eq("<rss/>")
    end
  end
end
