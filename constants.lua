local Constants = {
    numDeckBuildings = 10,
    numAutoBattlers = 3000,
    numIterations = 500,
    numCardsInDeck = 40,
    numCardsInHand = 7,
    baseHp = 30,
    baseMana = 4,
    manaPerTurn = 1,
    hpLossPerTurn = 1,
    abilitiesCost = {
        guard = 2,
        fly = 1,
        charge = 2
    },
    veryBadCardThreshold = -3,
}

return Constants
