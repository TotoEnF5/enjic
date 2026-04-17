local Hand = class("Hand")

function Hand:init(cards)
    self.cards = cards
end

function Hand:drawMostExpensiveCard(maxMana)
    local maxCost = 0
    local index = -1

    for i, card in ipairs(self.cards) do
        local cost = card:getCost()
        if cost >= maxCost and cost <= maxMana then
            maxCost = cost
            index = i
        end
    end

    if index == -1 then
        return nil
    end

    local card = self.cards[index]
    table.remove(self.cards, index)

    return card
end

function Hand:__tostring()
    local str = "HAND: {\n"
    for _, card in ipairs(self.cards) do
        str = str .. "\t" .. tostring(card) .. "\n"
    end
    str = str .. "}"
    return str
end

return Hand
