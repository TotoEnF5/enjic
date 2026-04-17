local CardDatabase = {
    cards = {}
}

function CardDatabase.addPlayedCard(card)
    local stats = CardDatabase.cards[card:toId()] or { amountPlayed = 0, score = 0 }

    CardDatabase.cards[card:toId()] = {
        cost = card:getCost(),
        atk = card.atk,
        def = card.def,
        abilities = card.abilities,
        amountPlayed = stats.amountPlayed + 1,
        score = stats.score
    }
end

function CardDatabase.goodCard(card)
    local stats = CardDatabase.cards[card:toId()] or { amountPlayed = 0, score = 0 }

    CardDatabase.cards[card:toId()] = {
        cost = card:getCost(),
        atk = card.atk,
        def = card.def,
        abilities = card.abilities,
        amountPlayed = stats.amountPlayed,
        score = stats.score + 1
    }
end

function CardDatabase.badCard(card)
    local stats = CardDatabase.cards[card:toId()] or { amountPlayed = 0, score = 0 }

    CardDatabase.cards[card:toId()] = {
        cost = card:getCost(),
        atk = card.atk,
        def = card.def,
        abilities = card.abilities,
        amountPlayed = stats.amountPlayed,
        score = stats.score - 1
    }
end

function CardDatabase.writeToFile(filename)
    local file, err = io.open(filename, "w")
    if file == nil then
        error(err)
    end

    file:write("id,cost,atk,def,guard,fly,charge,amount played,score\n")

    for cardId, stats in pairs(CardDatabase.cards) do
        local str = cardId .. ","
        str = str .. tostring(stats.cost) .. ","
        str = str .. tostring(stats.atk) .. ","
        str = str .. tostring(stats.def) .. ","
        str = str .. tostring(stats.abilities.guard) .. ","
        str = str .. tostring(stats.abilities.fly) .. ","
        str = str .. tostring(stats.abilities.charge) .. ","
        str = str .. tostring(stats.amountPlayed) .. ","
        str = str .. tostring(stats.score) .. "\n"
        file:write(str)
    end

    file:close()
end

return CardDatabase
