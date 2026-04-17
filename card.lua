local Constants = require("constants")
local CardDatabase = require("cardDatabase")

local Card = class("Card")

function Card:init(atk, def, name, abilities)
    self.atk = atk
    self.def = def
    self.name = name or "Unnamed card"
    self.abilities = abilities or { guard = false, fly = false, charge = false }
    self.isActive = self.abilities.charge
end

function Card:getCost()
    local cost = (self.atk + self.def) / 2

    if self.abilities.guard then
        cost = cost + Constants.abilitiesCost.guard
    end
    if self.abilities.fly then
        cost = cost + Constants.abilitiesCost.fly
    end
    if self.abilities.charge then
        cost = cost + Constants.abilitiesCost.charge
    end

    return math.floor(cost)
end

function Card:toId()
    local str = self:getCost() .. "_" .. self.atk .. "_" .. self.def
    str = str .. "_" .. (self.abilities.guard and "1" or "0")
    str = str .. "_" .. (self.abilities.fly and "1" or "0")
    str = str .. "_" .. (self.abilities.charge and "1" or "0")
    return str
end

function Card:clone()
    local card = Card(self.atk, self.def, self.name, self.abilities)
    card.isActive = self.isActive
    card.score = self.score
    return card
end

function Card:__tostring()
    local score = 0
    if CardDatabase.cards[self:toId()] ~= nil then
        score = CardDatabase.cards[self:toId()].score
    end

    local str = "'" .. self.name .. "', "
    str = str .. self.atk .. " atk, " .. self.def .. " def, "
    str = str .. "guard: ".. tostring(self.abilities.guard) .. ", "
    str = str .. "fly: ".. tostring(self.abilities.fly) .. ", "
    str = str .. "charge: ".. tostring(self.abilities.charge) .. ", "
    str = str .. "score: ".. tostring(score)
    return str
end

return Card
