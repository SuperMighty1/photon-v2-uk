if (Photon2.ReloadComponentFile()) then return end
local COMPONENT = Photon2.LibraryComponent()
local sequence = Photon2.SequenceBuilder.New

COMPONENT.Author = "Photon"

COMPONENT.Credits = {
	Model = "Schmal",
	Code = "Mighty"
}

COMPONENT.Title = [[Whelen Liberty Justice (44") UK]]
COMPONENT.Category = "Lightbar"
COMPONENT.Model = "models/schmal/whelen_justice_44.mdl"

COMPONENT.Preview = {
	Position = Vector(),
	Angles = Angle( 0, 180, 0 ),
	Zoom = 0.9
}

COMPONENT.Templates = {
		["Mesh"] = {
		Mesh_static = {
			Model = "models/supermighty/photon/mesh/whelen_justice_bmesh.mdl",
			IntensityGainFactor = 10,
			IntensityLossFactor = 10,
            Scale = 1.0,
		},
	}
}

local bright = 2.5

COMPONENT.Elements = {
	[1] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l1", DrawMaterial = "photon/lights/whe_lib_corner_detail.png", Brightness = bright, Scale = 1.0 },
	[2] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l2", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[3] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l3", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[4] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l4", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[5] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l5", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[6] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l6", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[7] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l7", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[8] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l8", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[9] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l9", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[10] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l10", DrawMaterial = "photon/lights/whe_lib_corner_detail.png", Brightness = bright, Scale = 1.0 },
	[11] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l11", DrawMaterial = "photon/lights/whe_lib_corner_detail.png", Brightness = bright, Scale = 1.0 },
	[12] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l12", DrawMaterial = "photon/lights/whe_lib_corner_detail.png", Brightness = bright, Scale = 1.0 },
	[13] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l13", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[14] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l14", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[15] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l15", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[16] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l16", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[17] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l17", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[18] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l18", DrawMaterial = "photon/lights/whe_lib_detail.png", Brightness = bright, Scale = 1.0 },
	[19] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l19", DrawMaterial = "photon/lights/whe_lib_corner_detail.png", Brightness = bright, Scale = 1.0 },
	[20] = { "Mesh_static", Vector( 0, 0, 0 ), Angle( 0, 0, 0 ), "schmal/photon/whelen_justice/l20", DrawMaterial = "photon/lights/whe_lib_corner_detail.png", Brightness = bright, Scale = 1.0 },



}

COMPONENT.StateMap = "[B] 1 2 3 4 5 6 7 8 9 10 11 12 13 15 16 18 19 20 [R] 14 17"

COMPONENT.ElementGroups = {
}

COMPONENT.Segments = {
	ALL = {
		Frames = {
			[1] = "1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20",
			[2] = "1 3 4 5 19 18 16 14",
			[3] = "6 7 8 10 12 13 15 17",
		},
		Sequences = {
			["ON"] = { 3 },
			Flash = sequence():QuadFlash( 2, 3 ),
		}
	},
}

COMPONENT.Inputs = {
	["Emergency.Warning"] = {
		["MODE3"] = {
			ALL = "Flash",
		},
	},
}