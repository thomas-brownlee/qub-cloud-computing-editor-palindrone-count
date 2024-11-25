# frozen_string_literal: true

def palindrome(word)
  return true if (word == word.reverse) && !word.empty? && word.length >= 1

  false
end

def count_palindrome(text)
  responce = {
    error: true,
    message: 'Responce is not populated',
    answer: 0
  }

  responce[:error] = false

  words = text.split(/\W+/)
  words.each do |word|
    responce[:answer] += 1 if palindrome(word)
  end

  responce[:message] = if responce[:answer] >= 1
                         'Responce contains palindromes'
                       else
                         'Responce doesnt contain a palindrome'
                       end

  responce.to_json
end
