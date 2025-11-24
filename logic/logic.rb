require "../config/config"
include Expressions

module GameState
    IN_PROGRESS, PAUSED, WON, LOST = *0..2
end

$level = -1;

def setup window 
    levelFile = File.new("../config/level.txt", "r")
    # in case the user has edited level.txt, and it in invalid
    begin
        level = levelFile.gets.to_i
        if level >= 0 and level < EXPRESSIONS.length
            $level = level
        end
    rescue
        $level = 0
    ensure
        # in case the user has edited level.txt, but written an invalid integer (negative, or too large)
        if $level == -1
            $level = 0
        end
    end
    levelFile.close

    expression = EXPRESSIONS[$level]
    expr = expression.expr
    window.expr_hidden = setupHangmanExpression expr
    return expression.img
end

def setupHangmanExpression expression
    lines = Array.new

    expr = expression.downcase();
    line = ""
    i = 0
    while i < expr.length
        next_char = expr[i]
        # break lines at the first space after 10 characters
        if next_char == " " and line.length > 10
            lines << line
            line = ""
            i += 1
            next
        end
        line += expression[i]
        i += 1
    end
    lines << line
    lines
end

def handle_key (window, letter)
    expr = window.expr_hidden
    completed = true
    wrong_guess = true
    line_counter = 0
    while line_counter < expr.length
        line = expr[line_counter]
        index = 0
        while index < line.length
            if line[index].letter_value.downcase == letter 
                if line[index].letter_displayed == "_"
                    line[index].letter_displayed = line[index].letter_value
                end
                wrong_guess = false
            end
            if line[index].letter_displayed == "_"
                completed = false
            end
            index += 1
        end
        line_counter += 1
    end
    if completed
        window.game_state = GameState::WON
        Gosu::Song.new("../media/hoo_yaa.mp3").play
        # write the latest level to file so the user plays this level if they close the window and 
        # play again later
        $level += 1
        if $level < EXPRESSIONS.length
            levelFile = File.new("../config/level.txt", "w")
            levelFile.puts $level
            levelFile.close
        end
    end
    if wrong_guess
        window.incorrect_guesses += letter
        if window.incorrect_guesses.length == Expressions::MAX_INCORRECT_GUESSES
            window.game_state = GameState::LOST
            Gosu::Song.new("../media/neck_snap.mp3").play
        end
    end
end
