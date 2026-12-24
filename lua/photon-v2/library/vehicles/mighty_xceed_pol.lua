if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

-- Readable title of the vehicle
VEHICLE.Title = "xCeed Police"

-- Unique identifier of the BASE vehicle
VEHICLE.Vehicle = "mightxceed"

-- Spawn category of the vehicle
VEHICLE.Category = "Photon 2: Mighters"

-- The author of this vehicle file
VEHICLE.Author = "fuwaffle"

VEHICLE.Properties = {
	Skin = 0,
	Color = Color( 255, 255, 255 ),
}

-- Body-Group Example:
-- ["groupName"] = 1
VEHICLE.BodyGroups = {
	["Tires"] = 0,
}

-- Sub-Material Example:
-- [0] = "models/supermighty/kia_xceed/police"
VEHICLE.SubMaterials = {
	[0] = "models/supermighty/kia_xceed/skin1",
}
VEHICLE.Components = {	
	{
		Component = "photon_justice44_uk",
		Position = Vector( 0, -17, 76.8 ),
		Angles = Angle( 1.5, 90, 0 ),
		Scale = 0.85,
		BodyGroups = {
			["Takedowns"] = 1,
			["Tint_l"] = 1,
			["Tint_r"] = 1,
			["Straps"] = 1,
		},
	},
	{
		Component = "photon_liberty_ii_british",
		Position = Vector( 0, -19, 77.6 ),
		Angles = Angle( 1, 90, 0 ),
		Scale = 0,
	},
	{
		Component = "photon_uksiren_mighty",
		Position = Vector( -15, 102, 20.5 ),
		Angles = Angle( 90, 0, 0 ),
		Scale = 1,
	},
	{
		Component = "photon_standard_xceed",
		Position = Vector( 0, 0, 0 ),
		Angles = Angle( 0, 0, 0 ),
		Scale = 1,
	},

}

-- Props Example:

VEHICLE.Props = {

}

VEHICLE.Schema = {
    ["Emergency.Warning"] = {
        { Label = "PRIMARY" },
        { Mode = "MODE3", Label = "RESPONSE" },
    },
}