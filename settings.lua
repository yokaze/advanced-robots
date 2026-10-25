utility = require("utility")

for i = 1, 3 do
	name = utility.get_tiered_robot_name("construction", "fast", i)
	data:extend({
		{
			type = "int-setting",
			name = name,
			setting_type = "startup",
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
			default_value = 0,
			minimum_value = 0,
		},
	})
end
