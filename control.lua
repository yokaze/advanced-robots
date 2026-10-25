utility = require("utility")

function add_initial_items(event)
	local player = game.players[event.player_index]

	for i = 1, 3 do
		name = utility.get_tiered_robot_name("construction", "fast", i)
		count = settings.startup[name].value
		if count > 0 then
			player.insert({ name = name, count = count })
		end
	end

	for i = 1, 3 do
		name = utility.get_tiered_robot_name("construction", "heavy", i)
		count = settings.startup[name].value
		if count > 0 then
			player.insert({ name = name, count = count })
		end
	end

	for i = 1, 3 do
		name = utility.get_tiered_robot_name("logistic", "fast", i)
		count = settings.startup[name].value
		if count > 0 then
			player.insert({ name = name, count = count })
		end
	end

	for i = 1, 3 do
		name = utility.get_tiered_robot_name("logistic", "heavy", i)
		count = settings.startup[name].value
		if count > 0 then
			player.insert({ name = name, count = count })
		end
	end
end

script.on_event(defines.events.on_cutscene_cancelled, add_initial_items)
