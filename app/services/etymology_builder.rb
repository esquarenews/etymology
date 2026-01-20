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
    "Proto-West Germanic" => {
      place: "Rhine region",
      coords: [50.0, 8.0],
      period: "-200-400",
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
    "Proto-West Germanic" => "Proto-West Germanic",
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
    "Proto-West Germanic" => "gmw-pro",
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

  LANGUAGE_LABELS = {
    "en" => "Modern English",
    "enm" => "Middle English",
    "ang" => "Old English",
    "non" => "Old Norse",
    "fro" => "Old French",
    "fr" => "French",
    "la" => "Latin",
    "stq" => "Saterland Frisian",
    "grc" => "Ancient Greek",
    "el" => "Greek",
    "gem-pro" => "Proto-Germanic",
    "gmw-pro" => "Proto-West Germanic",
    "ine-pro" => "Proto-Indo-European",
    "sla-pro" => "Proto-Slavic",
    "goh" => "Old High German",
    "de" => "German",
    "prg" => "Old Prussian",
    "sga" => "Old Irish",
    "ga" => "Irish",
    "es" => "Spanish",
    "pt" => "Portuguese",
    "it" => "Italian",
    "ru" => "Russian",
    "nl" => "Dutch",
    "no" => "Norwegian",
    "sv" => "Swedish",
    "fa" => "Persian",
    "ar" => "Arabic",
    "sa" => "Sanskrit",
    "hi" => "Hindi",
    "tr" => "Turkish",
    "he" => "Hebrew"
  }.freeze

  def initialize(client: WiktionaryClient.new)
    @client = client
  end

  def build(word)
    wikitext = @client.fetch_wikitext(word)
    return empty_payload(word) unless wikitext

    origin_text = extract_etymology_text(wikitext)
    cleaned_origin = normalize_wikitext(origin_text)
    chain_text = filter_origin_for_chain(cleaned_origin)
    ipa = extract_pronunciation(wikitext)
    terms_by_language = extract_terms_by_language(chain_text)

    languages = extract_languages(chain_text)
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
    return "" if wikitext.nil? || wikitext.empty?

    english_section = wikitext.match(/^==English==\s*(.*?)(?=^==[^=]|\z)/m)
    content = english_section ? english_section[1] : wikitext

    match = content.match(/^===Etymology(?: \d+)?===\s*(.*?)(?=^===|^==|\z)/m)
    return match[1] if match

    fallback_match = wikitext.match(/^==Etymology(?: \d+)?==\s*(.*?)(?=^==[^=]|\z)/m)
    return fallback_match[1] if fallback_match

    ""
  end

  def normalize_wikitext(text)
    return "" if text.nil? || text.empty?

    normalized = text.dup
    normalized.gsub!(/\{\{(?:m|l|link)\|([^}]+)\}\}/i) do
      parts = Regexp.last_match(1).split("|")
      lang_code = parts.shift
      term = parts.shift.to_s.strip
      gloss = parts.reverse.find { |part| !part.include?("=") && !part.strip.empty? }
      language_label = language_name_for(lang_code)
      text = language_label ? "#{language_label} #{term}" : term
      gloss && !gloss.strip.empty? ? "#{text} (\"#{gloss.strip}\")" : text
    end
    normalized.gsub!(/\{\{(?:inh|der|bor|borrowed)\|([^}]+)\}\}/i) do
      parts = Regexp.last_match(1).split("|")
      source_code = parts[1]
      term = parts[2].to_s.strip
      gloss = parts.find { |part| part.start_with?("t=") }&.sub(/^t=/, "")&.strip
      language_label = language_name_for(source_code)
      text = language_label ? "#{language_label} #{term}" : term
      gloss && !gloss.empty? ? "#{text} (\"#{gloss}\")" : text
    end
    normalized.gsub!(/\{\{(?:cog|cognate)\|([a-z-]+)\|([^|}]+)(?:\|[^}]*)?\}\}/i) do
      language_label = language_name_for(Regexp.last_match(1))
      term = Regexp.last_match(2).strip
      next "" if term == "-"

      language_label ? "#{language_label} #{term}" : term
    end
    normalized.gsub!(/\{\{(?:prefix|suffix|compound)\|[^|}]+\|([^|}]+)\|([^|}]+)(?:\|[^}]*)?\}\}/i) do
      "#{Regexp.last_match(1)} + #{Regexp.last_match(2)}"
    end
    normalized.gsub!(/\{\{af\|([^}]+)\}\}/i) do
      parts = Regexp.last_match(1).split("|")
      cleaned = parts.reject { |part| part.include?("=") || part == "nocat=1" }
      cleaned.shift if cleaned.first&.match?(/^[a-z-]+$/)

      t1 = parts.find { |part| part.start_with?("t1=") }&.sub(/^t1=/, "")&.strip
      t2 = parts.find { |part| part.start_with?("t2=") }&.sub(/^t2=/, "")&.strip
      pos2 = parts.find { |part| part.start_with?("pos2=") }&.sub(/^pos2=/, "")&.strip

      term1 = cleaned[0].to_s.strip
      term2 = cleaned[1].to_s.strip

      term1 = "#{term1} (\"#{t1}\")" if t1 && !t1.empty?
      term2 = "#{term2} (#{pos2})" if pos2 && !pos2.empty?
      term2 = "#{term2} (\"#{t2}\")" if t2 && !t2.empty?

      [term1, term2].reject(&:empty?).join(" + ")
    end
    normalized.gsub!(/\{\{m-g\|([^}]+)\}\}/i) do
      "\"#{Regexp.last_match(1).strip}\""
    end
    normalized.gsub!(/\{\{ss\|[^|}]+(?:\|type=([a-z]))?[^}]*\}\}/i) do
      type = Regexp.last_match(1)
      case type
      when "p"
        "pejorative semantic shift"
      when "a"
        "ameliorative semantic shift"
      else
        "semantic shift"
      end
    end
    normalized.gsub!(/\{\{(?:gloss|sense)\|([^}]+)\}\}/i) do
      "\"#{Regexp.last_match(1).strip}\""
    end
    normalized.gsub!(/\{\{(?:lb|label)\|[^|}]+\|([^}]+)\}\}/i) do
      Regexp.last_match(1).split("|").map(&:strip).reject(&:empty?).join(", ")
    end
    normalized.gsub!(/<ref[^>]*>.*?<\/ref>/m, " ")
    normalized.gsub!(/\{\{[^}]+\}\}/, " ")
    normalized.gsub!(/\[\[(?:[^\]|]*\|)?([^\]|]+)\]\]/, "\\1")
    normalized.gsub!(/'''+/, "")
    normalized.gsub!(/\s+/, " ")
    trimmed = normalized.strip
    sentences = trimmed.split(/(?<=[.])\s+/)
    main_sentences = sentences.reject { |sentence| sentence.strip.downcase.start_with?("cognate with") }

    main = main_sentences.join(" ").strip

    highlight_sentences = sentences.select do |sentence|
      sentence.match?(/\b(sense|semantic shift|pejorative|meaning)\b/i)
    end

    highlight_sentences.each do |sentence|
      next if sentence.strip.empty?
      next if main.include?(sentence.strip)

      main = "#{main} #{sentence.strip}".strip
    end
    if main.count("(") > main.count(")")
      open_index = main.rindex("(")
      main = main[0...open_index].to_s.strip
    end

    main.gsub!(/[,\s]+$/, "")
    main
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

    text.to_enum(:scan, /\{\{(?:m|l|link|inh|der|bor|borrowed|cog|cognate)\|([a-z-]+)\b/i).each do
      code = Regexp.last_match(1).downcase
      label = LANGUAGE_LABELS[code]
      canonical = label && LANGUAGE_ALIASES[label]
      next unless canonical

      matches << { canonical: canonical, index: Regexp.last_match.begin(0) }
    end

    matches.sort_by! { |entry| entry[:index] }
    ordered = []
    matches.each do |entry|
      ordered << entry[:canonical] unless ordered.include?(entry[:canonical])
    end

    ordered
  end

  def ensure_modern_english(languages)
    return ["Modern English", "Old English", "Proto-Germanic", "Proto-Indo-European"] if languages.empty?

    languages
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

    wikitext.scan(/\{\{(?:inh|der|bor|borrowed|cog)\|[^|}]+\|([a-z-]+)\|([^}|]+)(?:\|[^}]*)?\}\}/i) do |lang_code, term|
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
      sentence = sentences.find do |line|
        line.match?(/\b(sense|semantic shift|pejorative|meaning|used)\b/i) &&
          !line.match?(/\bfrom\b/i)
      end
      notes[language] = sentence if sentence && !sentence.strip.empty?
    end

    notes
  end

  def extract_related_by_language(origin, languages)
    return {} if origin.nil? || origin.empty?

    sentences = origin.split(/(?<=[.])\s+/)
    related = {}

    sentences.each do |sentence|
      next unless sentence.match?(/related to/i)

      fragment = sentence[/related to\s+(.+?)(?:;|\.|, and|, but|$)/i, 1]
      next unless fragment && !fragment.strip.empty?

      languages.each do |language|
        next unless fragment.downcase.include?(language.downcase)

        related[language] = "Related to #{fragment.strip}"
      end
    end

    related
  end

  def language_name_for(code)
    return nil unless code

    LANGUAGE_LABELS[code.downcase]
  end

  def filter_origin_for_chain(text)
    return "" if text.nil? || text.empty?

    filtered = text.dup
    filtered.gsub!(/compare [^.;)]+/i, "")
    filtered.gsub!(/related to [^.;)]+/i, "")
    filtered.gsub!(/\s+/, " ")
    filtered.strip
  end
end
