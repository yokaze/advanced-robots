require("utility")

construction_robot = data.raw["construction-robot"]["construction-robot"]
logistic_robot = data.raw["logistic-robot"]["logistic-robot"]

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
