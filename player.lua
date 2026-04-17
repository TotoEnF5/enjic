local Constants = require("constants")
local Hand = require("hand")
local Board = require("board")
local CardDatabase = require("cardDatabase")

local Player = class("Player")

function Player:init(name, deck)
    self.name = name
    self.hand = Hand({})
    self.board = Board()
    self.deck = deck
    self.mana = Constants.baseMana
    self.hp = Constants.baseHp
end

function Player:drawInitialHand()
    local hand = self.deck:draw(Constants.numCardsInDeck)
    self.hand.cards = hand
end

function Player:drawCard()
    local card = self.deck:draw()
    table.insert(self.hand.cards, card)
end

function Player:turn()
    self.mana = self.mana + Constants.manaPerTurn

    while true do
        local card = self.hand:drawMostExpensiveCard(self.mana)
        if card == nil then
            break
        end

        self.board:addCard(card)
        self.mana = self.mana - card:getCost()
        CardDatabase.addPlayedCard(card)
    end

    if #self.deck.cards == 0 then
        self.hp = self.hp - Constants.hpLossPerTurn
    end
end

function Player:isDead()
    return self.hp <= 0
end

function Player:__tostring()
    return self.name .. ": " .. self.hp .. " hp, " .. self.mana .. " mana"
end

return Player
