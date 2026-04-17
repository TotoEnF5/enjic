class = require("class")

local Constants = require("constants")
local Deck = require("deck")
local AutoBattler = require("autoBattler")

local coolDeck = Deck.createFromCardsFile("TotoEnDeck.txt")
local opponentDeck = Deck.createFromCardsFile("cards.txt", Constants.numCardsInDeck);

local battler = AutoBattler(coolDeck, opponentDeck)
battler:battleLoop()

print("Deck won " .. battler.gamesWonByP1 .. " / " .. Constants.numIterations * 2 .. " games against a random deck.")
