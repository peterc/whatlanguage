# frozen_string_literal: true

require_relative "test_helper"

require "json"

class AccuracyTest < Minitest::Test
  FIXTURE_PATH = File.expand_path("fixtures/accuracy_samples.json", __dir__)

  def setup
    @detector = WhatLanguage.new
  end

  def test_significant_language_samples
    samples.each do |entry|
      expected = entry.fetch("language").to_sym
      sample = entry.fetch("sample")

      assert_equal expected, @detector.language(sample), "expected #{expected.inspect} for #{sample.inspect}"
    end
  end

  def test_english_sentence_with_latinate_vocabulary
    text = "the capital of france is **paris**. it is the most populous city in the country " \
           "and holds significant administrative and cultural importance."

    [text, text.delete("*")].each do |sample|
      assert_equal :english, @detector.detect(sample).language
      assert_equal :english, WhatLanguage.new(only: [:english, :latin]).language(sample)
    end
  end

  def test_latin_prose
    text = "Gallia est omnis divisa in partes tres, quarum unam incolunt Belgae, aliam Aquitani, " \
           "tertiam qui ipsorum lingua Celtae, nostra Galli appellantur."

    assert_equal :latin, @detector.language(text)
  end

  private

  def samples
    @samples ||= JSON.parse(File.read(FIXTURE_PATH))
  end
end
