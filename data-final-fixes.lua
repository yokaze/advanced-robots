require("utility")

construction_robot = data.raw["construction-robot"]["construction-robot"]
logistic_robot = data.raw["logistic-robot"]["logistic-robot"]

-- Override the default capacity first, so that MK1-3 scale from it --
construction_capacity = settings.startup["yokaze-construction-robot-capacity"].value
if construction_capacity > 0 then
	construction_robot.max_payload_size = construction_capacity
end

logistic_capacity = settings.startup["yokaze-logistic-robot-capacity"].value
if logistic_capacity > 0 then
	logistic_robot.max_payload_size = logistic_capacity
end

for i = 1, 3 do
	name = utility.get_tiered_robot_name("construction", "fast", i)
	spec = utility.get_fast_robot_spec(i)
	data.raw["construction-robot"][name] =
		utility.fill_robot_spec(construction_robot, data.raw["construction-robot"][name], spec)

	name = utility.get_tiered_robot_name("construction", "heavy", i)
	spec = utility.get_heavy_robot_spec(i)
	data.raw["construction-robot"][name] =
		utility.fill_robot_spec(construction_robot, data.raw["construction-robot"][name], spec)

	name = utility.get_tiered_robot_name("logistic", "fast", i)
	spec = utility.get_fast_robot_spec(i)
	data.raw["logistic-robot"][name] = utility.fill_robot_spec(logistic_robot, data.raw["logistic-robot"][name], spec)

	name = utility.get_tiered_robot_name("logistic", "heavy", i)
	spec = utility.get_heavy_robot_spec(i)
	data.raw["logistic-robot"][name] = utility.fill_robot_spec(logistic_robot, data.raw["logistic-robot"][name], spec)
end
