# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../src/palindrome'

# TestPalindromeFunction is a test suite for palindrome-related functions.
class TestPalindromeFunctions < Minitest::Test
  def test_internal_word_is_palindrome
    assert_equal true, palindrome('racecar')
  end

  def test_internal_word_is_not_palindrome
    assert_equal false, palindrome('racer')
  end

  def test_internal_word_is_empty
    assert_equal false, palindrome('')
  end

  def test_count_palindrome_is_empty
    responce = count_palindrome('')
    assert_equal true, responce[:error]
    assert_equal 'Responce contains empty text', responce[:string]
    assert_equal 0, responce[:answer]
  end

  def test_count_palindrome_is_non_ascii
    responce = count_palindrome('©')
    assert_equal true, responce[:error]
    assert_equal 'Responce contains non-ascii text', responce[:string]
    assert_equal 0, responce[:answer]
  end

  def test_count_palindrome_no_palindrome_present
    responce = count_palindrome('hello world')
    assert_equal false, responce[:error]
    assert_equal 'Responce doesnt contain a palindrome', responce[:string]
    assert_equal 0, responce[:answer]
  end

  def test_count_palindrome_has_one_palindrome_present
    responce = count_palindrome('hello world hannah')
    assert_equal false, responce[:error]
    assert_equal 'Responce contains palindromes', responce[:string]
    assert_equal 1, responce[:answer]
  end

  def test_count_palindrome_has_multiple_palindrome_present
    responce = count_palindrome('hello world hannah hello world bob')
    assert_equal false, responce[:error]
    assert_equal 'Responce contains palindromes', responce[:string]
    assert_equal 2, responce[:answer]
  end
end
