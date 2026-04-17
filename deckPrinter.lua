class = require("class")

local Deck = require("deck")
local CardDatabase = require("cardDatabase")

local deck = Deck.createFromCardsFile("TotoEnDeck.txt")
for _, card in ipairs(deck.cards) do
    CardDatabase.addPlayedCard(card)
end

CardDatabase.writeToFile("a")
