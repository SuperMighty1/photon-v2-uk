if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

-- Readable title of the vehicle
VEHICLE.Title = "MG ZS Police"

-- Unique identifier of the BASE vehicle
VEHICLE.Vehicle = "mightzs25"

-- Spawn category of the vehicle
VEHICLE.Category = "Photon 2: Mighters"

-- The author of this vehicle file
VEHICLE.Author = "fuwaffle"

VEHICLE.Properties = {
	Skin = 0,
	Color = Color( 255, 255, 255 ),
}

-- Sub-Material Example:
-- [0] = "models/supermighty/kia_xceed/police"
VEHICLE.SubMaterials = {
	[0] = "models/supermighty/25_zs/skin",
}
VEHICLE.Components = {	{
		Component = "photon_uk_libertyii_48",
		Position = Vector( 0, -16.5, 84.5 ),
		Angles = Angle( 1, 90, 0 ),
		Scale = 1,
	},
	{
		Component = "photon_uk_mercura_quartz",
		Position = Vector( 20, -108.36, 32.8 ),
		Angles = Angle( 5, -82, 0 ),
		Scale = 1,
		Phase = "A",
	},
	{
		Component = "photon_uk_mercura_quartz",
		Position = Vector( -20, -108.36, 32.8 ),
		Angles = Angle( 5, -100, 0 ),
		Scale = 1,
		Phase = "B",
	},
	{
		Component = "photon_mighty_ion",
		Position = Vector( 9.6, 108, 35.5 ),
		Angles = Angle( 0, 0, 0 ),
		Scale = 0.79,
		Phase = "C",
	},
	{
		Component = "photon_mighty_ion",
		Position = Vector( -9.6, 108, 35.5 ),
		Angles = Angle( 0, 0, 0 ),
		Scale = 0.79,
		Phase = "D",
	},
	{
		Component = "photon_mighty_ion",
		Position = Vector( 14.5, 107, 34.8 ),
		Angles = Angle( 0, -4, 0 ),
		Scale = 0.79,
		Phase = "D",
		StateMap = "[W] 1 2"
	},
	{
		Component = "photon_mighty_ion",
		Position = Vector( -14.5, 107, 34.8 ),
		Angles = Angle( 0, -4, 0 ),
		Scale = 0.79,
		Phase = "C",
		StateMap = "[W] 1 2"
	},
	{
		Component = "photon_uksiren_mighty",
		Position = Vector( -15, 102, 20.5 ),
		Angles = Angle( 90, 0, 0 ),
		Scale = 1,
	},
	{
		Component = "photon_standard_zs",
		Position = Vector( 0, 0, 0 ),
		Angles = Angle( 0, 0, 0 ),
		Scale = 1,
	},
}

-- Props Example:
--	{
--		Model = "models/tdmcars/emergency/equipment/setina_bodyguard.mdl",
--		Position = Vector( 0, 100, 20 ),
--		Angles = Angle( 0, 0, 0 ),
--		Scale = 1,
--	}
VEHICLE.Props = {}

VEHICLE.Schema = {
    ["Emergency.Warning"] = {
        { Label = "PRIMARY" },
        { Mode = "MODE3", Label = "RESPONSE" },
    },
}