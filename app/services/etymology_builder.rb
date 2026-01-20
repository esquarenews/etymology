# frozen_string_literal: true

class EtymologyBuilder
  PALETTE = %w[vermillion indigo jade umber cobalt].freeze

  LANGUAGE_MAP = {
    "Modern English" => {
      place: "London, England",
      coords: [51.5074, -0.1278],
      period: "1500-present",
      pronunciation: "modern"
    },
    "Middle English" => {
      place: "London, England",
      coords: [51.5074, -0.1278],
      period: "1100-1500",
      pronunciation: "varies"
    },
    "Old English" => {
      place: "Winchester, England",
      coords: [51.0632, -1.308],
      period: "500-1100",
      pronunciation: "reconstructed"
    },
    "Old Norse" => {
      place: "Oslo, Norway",
      coords: [59.9139, 10.7522],
      period: "700-1300",
      pronunciation: "reconstructed"
    },
    "Old French" => {
      place: "Paris, France",
      coords: [48.8566, 2.3522],
      period: "800-1400",
      pronunciation: "varies"
    },
    "French" => {
      place: "Paris, France",
      coords: [48.8566, 2.3522],
      period: "1400-present",
      pronunciation: "modern"
    },
    "Latin" => {
      place: "Rome, Italy",
      coords: [41.9028, 12.4964],
      period: "-700-500",
      pronunciation: "classical"
    },
    "Late Latin" => {
      place: "Rome, Italy",
      coords: [41.9028, 12.4964],
      period: "200-600",
      pronunciation: "reconstructed"
    },
    "Ancient Greek" => {
      place: "Athens, Greece",
      coords: [37.9838, 23.7275],
      period: "-800-300",
      pronunciation: "reconstructed"
    },
    "Greek" => {
      place: "Athens, Greece",
      coords: [37.9838, 23.7275],
      period: "-300-present",
      pronunciation: "varies"
    },
    "Proto-Germanic" => {
      place: "Jutland, Denmark",
      coords: [56.2639, 9.5018],
      period: "-500-200",
      pronunciation: "reconstructed"
    },
    "Proto-Indo-European" => {
      place: "Pontic-Caspian steppe",
      coords: [48.0, 45.0],
      period: "-4500--2500",
      pronunciation: "reconstructed"
    },
    "Old High German" => {
      place: "Regensburg, Germany",
      coords: [49.0134, 12.1016],
      period: "700-1100",
      pronunciation: "reconstructed"
    },
    "German" => {
      place: "Berlin, Germany",
      coords: [52.52, 13.405],
      period: "1500-present",
      pronunciation: "modern"
    },
    "Sanskrit" => {
      place: "Varanasi, India",
      coords: [25.3176, 82.9739],
      period: "-1500--500",
      pronunciation: "reconstructed"
    },
    "Arabic" => {
      place: "Baghdad, Iraq",
      coords: [33.3152, 44.3661],
      period: "600-present",
      pronunciation: "varies"
    },
    "Persian" => {
      place: "Shiraz, Iran",
      coords: [29.5918, 52.5836],
      period: "900-present",
      pronunciation: "modern"
    },
    "Old Irish" => {
      place: "Dublin, Ireland",
      coords: [53.3498, -6.2603],
      period: "600-900",
      pronunciation: "reconstructed"
    },
    "Irish" => {
      place: "Dublin, Ireland",
      coords: [53.3498, -6.2603],
      period: "1200-present",
      pronunciation: "modern"
    },
    "Spanish" => {
      place: "Madrid, Spain",
      coords: [40.4168, -3.7038],
      period: "1500-present",
      pronunciation: "modern"
    },
    "Portuguese" => {
      place: "Lisbon, Portugal",
      coords: [38.7223, -9.1393],
      period: "1500-present",
      pronunciation: "modern"
    },
    "Italian" => {
      place: "Florence, Italy",
      coords: [43.7696, 11.2558],
      period: "1300-present",
      pronunciation: "modern"
    },
    "Old Japanese" => {
      place: "Nara, Japan",
      coords: [34.6851, 135.8048],
      period: "700-1100",
      pronunciation: "reconstructed"
    },
    "Japanese" => {
      place: "Kyoto, Japan",
      coords: [35.0116, 135.7681],
      period: "1100-present",
      pronunciation: "modern"
    },
    "Classical Chinese" => {
      place: "Xi'an, China",
      coords: [34.3416, 108.9398],
      period: "-500-200",
      pronunciation: "reconstructed"
    },
    "Chinese" => {
      place: "Xi'an, China",
      coords: [34.3416, 108.9398],
      period: "200-present",
      pronunciation: "modern"
    },
    "Russian" => {
      place: "Moscow, Russia",
      coords: [55.7558, 37.6173],
      period: "1000-present",
      pronunciation: "modern"
    },
    "Hindi" => {
      place: "Delhi, India",
      coords: [28.6139, 77.209],
      period: "1500-present",
      pronunciation: "modern"
    },
    "Turkish" => {
      place: "Ankara, Turkey",
      coords: [39.9334, 32.8597],
      period: "1200-present",
      pronunciation: "modern"
    },
    "Hebrew" => {
      place: "Jerusalem, Israel",
      coords: [31.7683, 35.2137],
      period: "-1000-present",
      pronunciation: "varies"
    },
    "Dutch" => {
      place: "Amsterdam, Netherlands",
      coords: [52.3676, 4.9041],
      period: "1200-present",
      pronunciation: "modern"
    }
  }.freeze

  LANGUAGE_ALIASES = {
    "English" => "Modern English",
    "Modern English" => "Modern English",
    "Middle English" => "Middle English",
    "Old English" => "Old English",
    "Old Norse" => "Old Norse",
    "Old French" => "Old French",
    "French" => "French",
    "Latin" => "Latin",
    "Late Latin" => "Late Latin",
    "Ancient Greek" => "Ancient Greek",
    "Greek" => "Greek",
    "Proto-Germanic" => "Proto-Germanic",
    "Proto-Indo-European" => "Proto-Indo-European",
    "Old High German" => "Old High German",
    "German" => "German",
    "Sanskrit" => "Sanskrit",
    "Arabic" => "Arabic",
    "Persian" => "Persian",
    "Old Irish" => "Old Irish",
    "Irish" => "Irish",
    "Spanish" => "Spanish",
    "Portuguese" => "Portuguese",
    "Italian" => "Italian",
    "Old Japanese" => "Old Japanese",
    "Japanese" => "Japanese",
    "Classical Chinese" => "Classical Chinese",
    "Chinese" => "Chinese",
    "Russian" => "Russian",
    "Hindi" => "Hindi",
    "Turkish" => "Turkish",
    "Hebrew" => "Hebrew",
    "Dutch" => "Dutch"
  }.freeze

  LANGUAGE_CODE_MAP = {
    "Modern English" => "en",
    "Middle English" => "enm",
    "Old English" => "ang",
    "Old Norse" => "non",
    "Old French" => "fro",
    "French" => "fr",
    "Latin" => "la",
    "Late Latin" => "la",
    "Ancient Greek" => "grc",
    "Greek" => "el",
    "Proto-Germanic" => "gem-pro",
    "Proto-Indo-European" => "ine-pro",
    "Old High German" => "goh",
    "German" => "de",
    "Sanskrit" => "sa",
    "Arabic" => "ar",
    "Persian" => "fa",
    "Old Irish" => "sga",
    "Irish" => "ga",
    "Spanish" => "es",
    "Portuguese" => "pt",
    "Italian" => "it",
    "Old Japanese" => "ojp",
    "Japanese" => "ja",
    "Classical Chinese" => "lzh",
    "Chinese" => "zh",
    "Russian" => "ru",
    "Hindi" => "hi",
    "Turkish" => "tr",
    "Hebrew" => "he",
    "Dutch" => "nl"
  }.freeze

  def initialize(client: WiktionaryClient.new)
    @client = client
  end

  def build(word)
    wikitext = @client.fetch_wikitext(word)
    return empty_payload(word) unless wikitext

    origin_text = extract_etymology_text(wikitext)
    cleaned_origin = normalize_wikitext(origin_text)
    ipa = extract_pronunciation(wikitext)
    terms_by_language = extract_terms_by_language(wikitext)

    languages = extract_languages(origin_text)
    languages = ensure_modern_english(languages)

    timeline = build_timeline(languages, ipa, terms_by_language, cleaned_origin)

    {
      word: word,
      origin: cleaned_origin,
      timeline: timeline,
      source: "https://en.wiktionary.org/wiki/#{word}"
    }
  end

  private

  def empty_payload(word)
    {
      word: word,
      origin: nil,
      timeline: [],
      source: "https://en.wiktionary.org/wiki/#{word}"
    }
  end

  def extract_etymology_text(wikitext)
    match = wikitext.match(/^==Etymology(?: \d+)?==\s*(.*?)\n==[^=]/m)
    return match[1] if match

    tail_match = wikitext.match(/^==Etymology(?: \d+)?==\s*(.*)\z/m)
    return tail_match[1] if tail_match

    ""
  end

  def normalize_wikitext(text)
    return "" if text.nil? || text.empty?

    normalized = text.dup
    normalized.gsub!(/<ref[^>]*>.*?<\/ref>/m, " ")
    normalized.gsub!(/\{\{[^}]+\}\}/, " ")
    normalized.gsub!(/\[\[(?:[^\]|]*\|)?([^\]|]+)\]\]/, "\\1")
    normalized.gsub!(/'''+/, "")
    normalized.gsub!(/\s+/, " ")
    normalized.strip
  end

  def extract_pronunciation(wikitext)
    section = wikitext[/^==Pronunciation==\s*(.*?)\n==[^=]/m, 1]
    section ||= wikitext[/^==Pronunciation==\s*(.*)\z/m, 1]
    return nil unless section

    ipa_match = section.match(/\{\{IPA\|[^|}]*\|([^}]+)\}\}/)
    return nil unless ipa_match

    ipa_match[1].split("|").first
  end

  def extract_languages(text)
    return [] if text.nil? || text.empty?

    downcased = text.downcase
    matches = LANGUAGE_ALIASES.map do |name, canonical|
      index = downcased.index(name.downcase)
      next unless index

      { canonical: canonical, index: index }
    end.compact

    matches.sort_by! { |entry| entry[:index] }
    ordered = []
    matches.each do |entry|
      ordered << entry[:canonical] unless ordered.include?(entry[:canonical])
    end

    ordered
  end

  def ensure_modern_english(languages)
    return ["Modern English", "Old English", "Proto-Germanic", "Proto-Indo-European"] if languages.empty?

    languages = languages.reject { |lang| lang == "Modern English" }
    ["Modern English"] + languages
  end

  def build_timeline(languages, ipa, terms_by_language, origin)
    color_map = {}
    color_index = 0
    notes_by_language = extract_notes_by_language(origin, languages)
    related_by_language = extract_related_by_language(origin, languages)

    languages.map.with_index(1) do |language, step|
      data = LANGUAGE_MAP[language]
      next unless data

      coords_key = data[:coords].join(",")
      color_map[coords_key] ||= PALETTE[color_index % PALETTE.size].tap { color_index += 1 }

      pronunciation = if language == "Modern English"
        ipa || data[:pronunciation]
      else
        data[:pronunciation]
      end

      language_code = LANGUAGE_CODE_MAP[language]
      forms = terms_by_language[language_code]&.take(3)
      notes = notes_by_language[language]
      related = related_by_language[language]

      {
        step: step,
        language: language,
        forms: forms,
        notes: notes,
        related: related,
        place: data[:place],
        period: data[:period],
        pronunciation: pronunciation,
        lat: data[:coords][0],
        lng: data[:coords][1],
        color_key: color_map[coords_key]
      }
    end.compact
  end

  def extract_terms_by_language(wikitext)
    terms = Hash.new { |hash, key| hash[key] = [] }
    return terms if wikitext.nil? || wikitext.empty?

    wikitext.scan(/\{\{(?:m|l|link)\|([a-z-]+)\|([^}|]+)(?:\|[^}]*)?\}\}/i) do |lang_code, term|
      cleaned = term.strip
      next if cleaned.empty?

      terms[lang_code.downcase] << cleaned unless terms[lang_code.downcase].include?(cleaned)
    end

    terms
  end

  def extract_notes_by_language(origin, languages)
    return {} if origin.nil? || origin.empty?

    sentences = origin.split(/(?<=[.])\s+/)
    notes = {}

    languages.each do |language|
      sentence = sentences.find { |line| line.downcase.include?(language.downcase) }
      notes[language] = sentence if sentence && !sentence.strip.empty?
    end

    notes
  end

  def extract_related_by_language(origin, languages)
    return {} if origin.nil? || origin.empty?

    sentences = origin.split(/(?<=[.])\s+/)
    related = {}

    languages.each do |language|
      sentence = sentences.find do |line|
        line.downcase.include?("related") && line.downcase.include?(language.downcase)
      end
      next unless sentence && !sentence.strip.empty?

      related[language] = sentence.strip
    end

    related
  end
end
