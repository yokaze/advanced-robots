function any(arr, pred)
	for _, value in ipairs(arr) do
		if pred(value) then
			return true
		end
	end
	return false
end

function multiply_unit_value(unit_value, ratio)
	local value = string.match(unit_value, "([%d%.]+)")
	return string.gsub(unit_value, value, tonumber(value) * ratio)
end

-- sub: fast or wide
function get_tiered_roboport_name(sub, tier)
	if tier == 0 then
		return "roboport"
	else
		return string.format("yokaze-%s-roboport-mk%d", sub, tier)
	end
end

-- category: construction or logistic
-- sub: fast or heavy
function get_tiered_robot_name(category, sub, tier)
	if tier == 0 then
		if category == "construction" then
			return "construction-robot"
		else
			return "logistic-robot"
		end
	else
		local tmpl = "yokaze-%s-%s-robot-mk%d"
		return string.format(tmpl, sub, category, tier)
	end
end

function get_tiered_robot_research_name(category, sub, tier)
	if tier == 0 then
		if category == "construction" then
			return "construction-robotics"
		else
			return "logistic-robotics"
		end
	else
		return get_tiered_robot_name(category, sub, tier)
	end
end

function get_fast_robot_spec(tier)
	return {
		speed = 2 ^ tier,
		cargo = tier,
		battery = (2 ^ tier) ^ 0.8,
		efficiency = (2 ^ tier) ^ 0.2,
	}
end

function get_heavy_robot_spec(tier)
	return {
		speed = tier,
		cargo = 2 ^ tier,
		battery = tier ^ 0.8,
		efficiency = tier ^ 0.2,
	}
end

function fill_robot_spec(base_entity, entity, spec)
	entity.speed = base_entity.speed * spec.speed
	entity.max_payload_size = base_entity.max_payload_size * spec.cargo
	entity.max_energy = utility.multiply_unit_value(base_entity.max_energy, spec.battery)
	entity.energy_per_move = utility.multiply_unit_value(base_entity.energy_per_move, 1 / spec.efficiency)
	return entity
end

return {
	any = any,
	get_fast_robot_spec = get_fast_robot_spec,
	get_heavy_robot_spec = get_heavy_robot_spec,
	get_tiered_roboport_name = get_tiered_roboport_name,
	get_tiered_robot_name = get_tiered_robot_name,
	get_tiered_robot_research_name = get_tiered_robot_research_name,
	fill_robot_spec = fill_robot_spec,
	multiply_unit_value = multiply_unit_value,
}
