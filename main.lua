class = require("class") ---@diagnostic disable-line

local Constants = require("constants")
local Deck = require("deck")
local DeckBuilder = require("deckBuilder")
local CardDatabase = require("cardDatabase")

local allCards = Deck.createFromCardsFile("cards.txt")
local bestDeckSoFar = Deck.createFromCardsTable(allCards.cards, Constants.numCardsInDeck)
local bestScoreSoFar = 0

for i = 1, Constants.numDeckBuildings do
    print("[" .. tostring(i) .. " / " .. Constants.numDeckBuildings .. "] New deck!")

    local deckBuilder = DeckBuilder()
    local deck, score = deckBuilder:buildDeck(allCards, bestDeckSoFar, bestDeckSoFar)

    if score > bestScoreSoFar then
        bestScoreSoFar = score
        bestDeckSoFar = deck
    end

    print("[" .. tostring(i) .. " / " .. Constants.numDeckBuildings .. "] Deck score: " .. tostring(score) .. " / " .. Constants.numIterations * 2)
    print()
end

bestDeckSoFar:writeToFile("TotoEnDeck.txt")

CardDatabase.writeToFile("cardsdb.csv")
