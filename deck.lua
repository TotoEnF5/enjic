local Card = require("card")

local Deck = class("Deck")

function Deck:init(cards)
    self.cards = cards
end

function Deck:shuffle()
    for i = #self.cards, 2, -1 do
        local j = math.random(i)
        self.cards[i], self.cards[j] = self.cards[j], self.cards[i]
    end
end

function Deck:sort()
    table.sort(self.cards, function (a, b)
        if a:getCost() == b:getCost() then
            if a.atk == b.atk then
                if a.def == b.def then
                    if a.abilities.guard == b.abilities.guard then
                        if a.abilities.fly == b.abilities.fly then
                            if a.abilities.charge == b.abilities.charge then
                                error("same card twice in deck")
                            else
                                return a.abilities.charge
                            end
                        else
                            return a.abilities.fly
                        end
                    else
                        return a.abilities.guard
                    end
                else
                    return a.def < b.def
                end
            else
                return a.atk < b.atk
            end
        else
            return a:getCost() < b:getCost()
        end
    end)
end

function Deck:draw(numCards)
    numCards = numCards or 1

    local cards = {}
    for _ = 1, numCards do
        local card = self.cards[1]
        table.remove(self.cards, 1)
        table.insert(cards, card)
    end

    if numCards == 1 then
        return cards[1]
    else
        return cards
    end
end

function Deck:removeCard(card)
    local index = -1
    for i, c in ipairs(self.cards) do
        if card:toId() == c:toId() then
            index = i
            break
        end
    end
    if index ~= -1 then
        table.remove(self.cards, index)
    end
end

function Deck:replaceRandomCard(from)
    local card = nil
    local ok = false
    while not ok do
        local index = math.random(#from)
        card = from[index]

        for _, deckCard in ipairs(self.cards) do
            if card:toId() == deckCard:toId() then
                break
            end

            ok = true
        end
    end

    return card
end

function Deck:writeToFile(filename)
    local file, err = io.open(filename, "w")
    if file == nil then
        error(err)
    end

    for _, card in ipairs(self.cards) do
        file:write(card:toId() .. "\n")
    end

    file:close()
end

function Deck:getNumAbilities()
    local numGuard = 0
    local numFly = 0
    local numCharge = 0

    for _, card in ipairs(self.cards) do
        if card.abilities.guard then
            numGuard = numGuard + 1
        end
        if card.abilities.fly then
            numFly = numFly + 1
        end
        if card.abilities.charge then
            numCharge = numCharge + 1
        end
    end

    return numGuard, numFly, numCharge
end

function Deck:clone()
    local cards = {}
    for _, card in ipairs(self.cards) do
        table.insert(cards, card:clone())
    end
    return Deck(cards)
end

function Deck:__tostring()
    local str = "DECK: {\n"
    for _, card in ipairs(self.cards) do
        str = str .. "\t" .. tostring(card) .. "\n"
    end
    str = str .. "}"
    return str
end

function Deck.createFromCardsFile(filename, numCardsInDeck, seed)
    local cards = {}

    local file, err = io.open(filename, "r")
    if file == nil then
        error(err)
    end

    local numLines = 0
    for line in file:lines() do
        local values = {}
        for word in string.gmatch(line, "[^_]+") do
            local num = tonumber(word)
            table.insert(values, num)
        end

        local abilities = {
            guard = values[4] == 1,
            fly = values[5] == 1,
            charge = values[6] == 1,
        }
        local card = Card(values[2], values[3], "cool card", abilities)
        table.insert(cards, card)

        numLines = numLines + 1
    end

    file:close()

    if numCardsInDeck == nil then
        return Deck(cards)
    else
        return Deck.createFromCardsTable(cards, numCardsInDeck, seed)
    end
end

function Deck.createFromCardsTable(cards, numCardsInDeck, seed)
    seed = seed or math.floor(os.time() + os.clock() * 1000000)
    math.randomseed(seed)

    local deckCards = {}
    for _ = 1, numCardsInDeck do
        local index = math.random(#cards)
        local card = cards[index]
        table.remove(cards, index)
        table.insert(deckCards, card)
    end

    return Deck(deckCards)
end

return Deck
