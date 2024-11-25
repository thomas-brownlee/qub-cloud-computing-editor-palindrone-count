# frozen_string_literal: true

def palindrome(word)
  return true if (word == word.reverse) && !word.empty?

  false
end

def count_palindrome(text)
  responce = {
    error: true,
    message: 'Responce is not populated',
    answer: 0
  }

  unless text.ascii_only?
    responce[:message] = 'Responce contains non-ascii text'
    return responce
  end

  if text.empty?
    responce[:message] = 'Responce contains empty text'
    return responce
  end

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

  responce
end
