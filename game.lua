local Player = require("player")

local Game = class("Game")

function Game:init(deckP1, deckP2, isPlayer1First)
    self.firstTurn = true
    self.isOver = false
    self.isPlayer1First = isPlayer1First
    self.winner = nil
    self.loser = nil

    self.p1 = Player("Player 1", deckP1)
    self.p2 = Player("Player 2", deckP2)

    self.p1:drawInitialHand()
    self.p2:drawInitialHand()
end

function Game:turn()
    local firstPlayer, secondPlayer

    if self.isPlayer1First then
        firstPlayer = self.p1
        secondPlayer = self.p2
    else
        firstPlayer = self.p2
        secondPlayer = self.p1
    end

    self:playerTurn(firstPlayer, secondPlayer)
    if self.isOver then
        return
    end

    self:playerTurn(secondPlayer, firstPlayer)
    if self.isOver then
        return
    end

    self.firstTurn = false
end

function Game:playerTurn(player, opponent)
    player:turn()

    if not self.firstTurn then
        player:drawCard()
    end

    for i, card in ipairs(player.board.cards) do
        if card.isActive then
            local hasGuard, guardingCard, guardingIndex = opponent.board:hasGuard()
            local hasFlyingGuard, flyingGuardingCard, flyingGuardingIndex = opponent.board:hasFlyingGuard()

            if hasGuard then
                initialGuardDef = guardingCard.def
            end
            if hasFlyingGuard then
                initialFlyingGuardDef = flyingGuardingCard.def
            end

            if hasFlyingGuard then
                flyingGuardingCard.def = flyingGuardingCard.def - card.atk
                card.def = card.def - flyingGuardingCard.atk
            elseif hasGuard then
                if card.abilities.fly then
                    opponent.hp = opponent.hp - card.atk
                else
                    guardingCard.def = guardingCard.def - card.atk
                    card.def = card.def - guardingCard.atk
                end
            else
                opponent.hp = opponent.hp - card.atk
            end

            if card.def <= 0 then
                table.remove(player.board.cards, i)
            end

            if hasGuard and guardingCard.def <= 0 then
                table.remove(opponent.board.cards, guardingIndex)
                hasGuard, guardingCard, guardingIndex = opponent.board:hasGuard()
            end

            if hasFlyingGuard and flyingGuardingCard.def <= 0 then
                table.remove(opponent.board.cards, flyingGuardingIndex)
                hasFlyingGuard, flyingGuardingCard, flyingGuardingIndex = opponent.board:hasFlyingGuard()
            end
        end
    end

    local atk = player.board:getTotalAtk()
    opponent.hp = opponent.hp - atk

    player.board:updateCards()

    if opponent:isDead() then
        self.isOver = true
        self.winner = player
        self.loser = opponent
    end
end

return Game
