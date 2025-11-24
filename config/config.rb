begin
  require 'Win32/Console/ANSI' if RUBY_PLATFORM =~ /win32/
rescue LoadError
  raise 'You must gem install win32console to use color on Windows'
end

class Expression
    attr_accessor :expr, :img

    def initialize (expr, img)
        @expr = expr
        @img = img
    end
end

module Expressions
    # variables MUST be all in uppercase!!
    MAX_INCORRECT_GUESSES = 7

    EXPRESSIONS = Array.new()
    EXPRESSIONS << Expression.new("qi", "../media/qi.jpg")
    EXPRESSIONS << Expression.new("dog", "../media/dog.png")
    EXPRESSIONS << Expression.new("owl", "../media/owl.jpg")
    EXPRESSIONS << Expression.new("boat", "../media/yacht.jpg")
    EXPRESSIONS << Expression.new("butt", "../media/butt.jpg")
    EXPRESSIONS << Expression.new("yacht", "../media/yacht.jpg")
    EXPRESSIONS << Expression.new("peachy", "../media/peachy.jpg")
    EXPRESSIONS << Expression.new("hollow", "../media/hollow.png")
    EXPRESSIONS << Expression.new("lengthy", "../media/ruler.png")
    EXPRESSIONS << Expression.new("rythym", "../media/heartbeat.png")
    EXPRESSIONS << Expression.new("A picture is worth a thousand words", "../media/picture_words.jpg")
    EXPRESSIONS << Expression.new("Curiosity killed the cat!", "../media/curious_cat.png")
    EXPRESSIONS << Expression.new("Cats have nine lives", "../media/cats_nine_lives.jpg")
    EXPRESSIONS << Expression.new("An apple a day keeps the doctor away", "../media/apple_no_doctor.jpg")
    EXPRESSIONS << Expression.new("To be, or not to be?", "../media/suicide_or_not.png")
    EXPRESSIONS << Expression.new("Congratulations! You've completed every level!", "../media/congratualtions.jpg")
end

index = 0
while index < Expressions::EXPRESSIONS.length
    if !File.exists?( Expressions::EXPRESSIONS[index].img )
        # https://kpumuk.info/ruby-on-rails/colorizing-console-ruby-script-output/
        puts "\033[31mWARNING: The file " + Expressions::EXPRESSIONS[index].img + " does not exist! \033[0m"
        Expressions::EXPRESSIONS.delete_at(index)
        index -= 1
    end
    index += 1
end

puts " "
