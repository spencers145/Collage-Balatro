local reshape = {
    object_type = "Consumable",
	key = 'reshape',
	set = 'Spectral',
    atlas = 'consumable_atlas',
	pos = { x = 7, y = 6 },
	cost = 4,
	unlocked = true,
	discovered = false,
    order = 9,
	config ={},
    can_use = function(self, card)
        return #G.hand.highlighted == 2 and not G.hand.highlighted[1].ability.group and not G.hand.highlighted[2].ability.group
        --#G.consumeables.cards < G.consumeables.config.card_limit
    end,
	use = function(self, card, area, copier)
        link_cards(G.hand.highlighted, card)
        --[[G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                play_sound("tarot1")
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            delay = 0.2,
                            func = function()
                                if #G.consumeables.cards < G.consumeables.config.card_limit then
                                local consumable = create_card('Polymino', G.consumeables, false, nil, false, true, nil,
                                    'Polymino')
                                consumable:add_to_deck()
                                G.consumeables:emplace(consumable)
                                G.GAME.consumeable_buffer = 0
                                play_sound("card1")
                            end
                            return true
                            end
                        }))
                return true
            end
        }))]]
    end,
}
return {name = {"Spectrals"}, items = {reshape}}