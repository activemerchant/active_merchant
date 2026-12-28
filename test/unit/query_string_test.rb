require 'test_helper'

class QueryStringTest < Test::Unit::TestCase
  def test_parses_and_unescapes_pairs
    assert_equal({ 'response' => ['1'], 'text' => ['Customer Added 100%'] }, parse('response=1&text=Customer+Added%20100%25'))
  end

  def test_collects_repeated_keys
    assert_equal({ 'a' => %w[1 2] }, parse('a=1&a=2'))
  end

  def test_splits_on_semicolons
    assert_equal({ 'a' => ['1'], 'b' => ['2'] }, parse('a=1;b=2'))
  end

  def test_keeps_equals_signs_in_values
    assert_equal({ 'a' => ['b=c'] }, parse('a=b=c'))
  end

  def test_distinguishes_blank_value_from_missing_value
    assert_equal({ 'a' => [''], 'b' => [] }, parse('a=&b'))
  end

  def test_keeps_malformed_percent_encoding
    assert_equal({ 'a' => ['100%'] }, parse('a=100%'))
  end

  def test_skips_empty_pairs
    assert_equal({ 'a' => ['1'] }, parse('&&a=1&'))
    assert_equal({}, parse(''))
  end

  def test_missing_key_returns_empty_array
    assert_equal [], parse('a=1')['missing']
  end

  private

  def parse(query)
    ActiveMerchant::QueryString.parse(query)
  end
end
