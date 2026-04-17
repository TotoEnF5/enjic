local Constants = require("constants")
local Game = require("game")

local AutoBattler = class("AutoBattler")

function AutoBattler:init(deckToTest, opponentDeck)
    self.gamesWonByP1 = 0
    self.gamesWonByP2 = 0
    self.deckToTest = deckToTest

    self.deckP2 = opponentDeck
end

function AutoBattler:battleLoop()
    local deckP1 = self.deckToTest:clone()
    local deckP2 = self.deckP2:clone()

    for _ = 1, Constants.numIterations do
        deckP1:shuffle()
        deckP2:shuffle()

        local game = Game(deckP1:clone(), deckP2:clone(), true)

        while not game.isOver do
            game:turn()
        end

        if game.winner.name == "Player 1" then
            self.gamesWonByP1 = self.gamesWonByP1 + 1
        elseif game.winner.name == "Player 2" then
            self.gamesWonByP2 = self.gamesWonByP2 + 1
        end
    end

    for _ = 1, Constants.numIterations do
        deckP1:shuffle()
        deckP2:shuffle()

        local game = Game(deckP1:clone(), deckP2:clone(), false)

        while not game.isOver do
            game:turn()
        end

        if game.winner.name == "Player 1" then
            self.gamesWonByP1 = self.gamesWonByP1 + 1
        elseif game.winner.name == "Player 2" then
            self.gamesWonByP2 = self.gamesWonByP2 + 1
        end
    end
end

return AutoBattler
