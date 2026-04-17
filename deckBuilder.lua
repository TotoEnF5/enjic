local Constants = require("constants")
local AutoBattler = require("autoBattler")
local CardDatabase = require("cardDatabase")

local DeckBuilder = class("DeckBuilder")

function DeckBuilder:buildDeck(allCards, baseDeck, opponentDeck)
    local score = 0
    local currentDeck = baseDeck:clone()
    local lastDeck = currentDeck:clone()
    local replacedCard = nil

    for i = 1, Constants.numAutoBattlers do
        local battler = AutoBattler(currentDeck, opponentDeck)
        battler:battleLoop()

        local currentScore = battler.gamesWonByP1
        if currentScore < score then
            currentDeck = lastDeck
            if replacedCard ~= nil then
                CardDatabase.badCard(replacedCard)
                --[[
                if CardDatabase.cards[replacedCard:toId()].score <= Constants.veryBadCardThreshold then
                    print("[" .. i .. "] Removing card " .. tostring(replacedCard))
                    allCards:removeCard(replacedCard)
                end
                ]]
            end
        else
            print("[" .. i .. "]" .. " From " .. score .. " to " .. currentScore .. " / " .. Constants.numIterations * 2)
            score = currentScore
            if replacedCard ~= nil then
                CardDatabase.goodCard(replacedCard)
            end
            replacedCard = currentDeck:replaceRandomCard(allCards.cards)
        end
    end

    return lastDeck, score

    --[[
    local numGuard, numFly, numCharge = lastDeck:getNumAbilities()
    print("Best deck " .. tostring(lastDeck))
    print("Guard: " .. numGuard .. " | Fly: " .. numFly .. " | numCharge: " .. numCharge)
    print("Score: " .. tostring(score) .. " / " .. Constants.numIterations * 2)
    print("Took " .. os.clock() .. " seconds")

    lastDeck:writeToFile("BEST_DECK.txt")
    ]]
end

return DeckBuilder
