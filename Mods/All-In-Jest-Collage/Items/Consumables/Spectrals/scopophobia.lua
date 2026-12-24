local scopophobia = {
    object_type = "Consumable",
	key = 'scopophobia',
	set = 'Spectral',
    atlas = 'consumable_atlas',
	pos = { x = 0, y = 7 },
	cost = 4,
	discovered = false,
    order = 8,
	config = {},
    loc_vars = function(self, info_queue)
        info_queue[#info_queue+1] = { key = "c_collagexdread_rotten", set = "Other" }
    end,
    in_pool = function (self, args)
        return G.PROFILES[G.SETTINGS.profile].career_stats.c_collage_wins >= 5
            and #G.consumeables.cards > 0
    end,
    can_use = function(self, card)
        return #G.consumeables.cards > 0
    end,
	use = function(self, card, area, copier)
        for key, value in pairs(G.consumeables.cards) do
            rot_card(value)
        end
    end,
}
return {name = {"Spectrals"}, items = {scopophobia}}