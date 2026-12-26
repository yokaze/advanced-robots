utility = require("utility")

-- Default robot capacity, 0 means no change --
for category, order in pairs({ construction = "a-a", logistic = "a-b" }) do
	data:extend({
		{
			type = "int-setting",
			name = string.format("yokaze-%s-robot-capacity", category),
			setting_type = "startup",
			order = order,
			default_value = 0,
			minimum_value = 0,
			maximum_value = 100,
		},
	})
end

-- Initial robot counts --
for i = 1, 3 do
	name = utility.get_tiered_robot_name("construction", "fast", i)
	data:extend({
		{
			type = "int-setting",
			name = name,
			setting_type = "startup",
			order = string.format("b-a-%d", i),
			default_value = 0,
			minimum_value = 0,
		},
	})
end

for i = 1, 3 do
	name = utility.get_tiered_robot_name("construction", "heavy", i)
	data:extend({
		{
			type = "int-setting",
			name = name,
			setting_type = "startup",
			order = string.format("b-b-%d", i),
			default_value = 0,
			minimum_value = 0,
		},
	})
end

for i = 1, 3 do
	name = utility.get_tiered_robot_name("logistic", "fast", i)
	data:extend({
		{
			type = "int-setting",
			name = name,
			setting_type = "startup",
			order = string.format("b-c-%d", i),
			default_value = 0,
			minimum_value = 0,
		},
	})
end

for i = 1, 3 do
	name = utility.get_tiered_robot_name("logistic", "heavy", i)
	data:extend({
		{
			type = "int-setting",
			name = name,
			setting_type = "startup",
			order = string.format("b-d-%d", i),
			default_value = 0,
			minimum_value = 0,
		},
	})
end
