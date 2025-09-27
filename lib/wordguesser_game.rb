class WordGuesserGame
  # add the necessary class methods, attributes, etc. here
  # to make the tests in spec/wordguesser_game_spec.rb pass.
   
  # Get a word from remote "random word" service
  attr_accessor :word, :guesses, :wrong_guesses

  def initialize(word)
    @word = word
    @guesses = ''
    @wrong_guesses = ''
  end

  def guess(letter)
    raise ArgumentError if letter.nil?

    ch = letter.to_s.strip[0]
    raise ArgumentError if ch.nil? || ch !~ /[A-Za-z]/

    ch = ch.downcase

    # repeated?
    return false if @guesses.include?(ch) || @wrong_guesses.include?(ch)

    if @word.include?(ch)
      @guesses << ch
    else
      @wrong_guesses << ch
    end
    true
  end

  # Reveal letters guessed so far, placeholder for the rest
  def word_with_guesses
    @word.chars.map { |c| @guesses.include?(c) ? c : '-' }.join
  end

  # :win if all distinct letters guessed, :lose if 7+ wrong, else :play
  def check_win_or_lose
    unique_letters = @word.chars.uniq
    all_found = unique_letters.all? { |c| @guesses.include?(c) }

    return :win  if all_found
    return :lose if @wrong_guesses.length >= 7
    :play
  end
  
  # You can test it by installing irb via $ gem install irb
  # and then running $ irb -I. -r app.rb
  # And then in the irb: irb(main):001:0> WordGuesserGame.get_random_word
  #  => "cooking"   <-- some random word
  def self.get_random_word
    require 'uri'
    require 'net/http'
    uri = URI('http://randomword.saasbook.info/RandomWord')
    Net::HTTP.new('randomword.saasbook.info').start do |http|
      return http.post(uri, "").body
    end
  end
end
