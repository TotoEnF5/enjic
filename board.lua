local Board = class("Board")

function Board:init()
    self.cards = {}
end

function Board:addCard(card)
    table.insert(self.cards, card)
end

function Board:getTotalAtk()
    local atk = 0
    for _, card in ipairs(self.cards) do
        atk = atk + card.atk
    end
    return atk
end

function Board:hasGuard()
    for i, card in ipairs(self.cards) do
        if card.abilities.guard then
            return true, card, i
        end
    end

    return false
end

function Board:hasFlyingGuard()
    for i, card in ipairs(self.cards) do
        if card.abilities.guard and card.abilities.fly then
            return true, card, i
        end
    end

    return false
end

function Board:updateCards()
    for _, card in ipairs(self.cards) do
        card.isActive = true
    end
end

function Board:__tostring()
    local str = "BOARD: {\n"
    for _, card in ipairs(self.cards) do
        str = str .. "\t" .. tostring(card) .. "\n"
    end
    str = str .. "}"
    return str
end

return Board
