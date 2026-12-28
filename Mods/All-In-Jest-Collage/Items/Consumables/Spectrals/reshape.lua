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
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = {set = 'Other', key = 'bunc_linked_group'}
    end,
    can_use = function(self, card)
        for _, value in pairs(G.hand.highlighted) do
            if value.ability.group then
                return false
            end
        end
        return #G.hand.highlighted <= 4 and #G.hand.highlighted > 0

        --#G.consumeables.cards < G.consumeables.config.card_limit
    end,
	use = function(self, card, area, copier)
        local card_to_destroy = pseudorandom_element(G.hand.highlighted, pseudoseed('reshape_destroy'))
        local other_cards = {}
        for _, card in ipairs(G.hand.highlighted) do
            if card ~= card_to_destroy then
                table.insert(other_cards, card)
            end
        end
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 1.5, func = function()
            card_to_destroy:start_dissolve()
            return true
        end }))
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 1, func = function()
            if #other_cards > 0 then
                link_cards(other_cards, self.key)
            end
            return true
        end }))

        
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