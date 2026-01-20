# frozen_string_literal: true

require "json"

class WiktionaryClient
  WIKTIONARY_URL = "https://en.wiktionary.org/w/api.php"

  def fetch_wikitext(word)
    response = Faraday.get(WIKTIONARY_URL, {
      action: "parse",
      page: word,
      prop: "wikitext",
      format: "json",
      redirects: 1
    })

    return nil unless response.success?

    payload = JSON.parse(response.body)
    payload.dig("parse", "wikitext", "*")
  rescue JSON::ParserError, Faraday::Error
    nil
  end
end
