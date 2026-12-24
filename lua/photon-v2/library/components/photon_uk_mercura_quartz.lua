if (Photon2.ReloadComponentFile()) then return end
local COMPONENT = Photon2.LibraryComponent()

COMPONENT.Author = "Photon"

COMPONENT.Credits = {
	Model = "W4nou",
	Code = "Mighty"
}

COMPONENT.PrintName = [[Mercura Quartz UK]]

COMPONENT.Model = "models/supermighty/bblast.mdl"

COMPONENT.SubMaterials = {
	--[2] = "models/supermighty/shared/matte_chrome"
}


COMPONENT.Templates = {
	["2D"] = {
		Primary = {
			Width 	= 2,
			Height	= 2,
			Shape = PhotonMaterial.GenerateLightQuad("photon/lights/sm_whe_lib_ii_half_shape.png").MaterialName,
			Detail = PhotonMaterial.GenerateLightQuad("photon/lights/sm_whe_lib_ii_half_bloom.png").MaterialName,
			Scale = 1
		},
	},
}

COMPONENT.StateMap = "[B] 1"

COMPONENT.Elements = { 
	[1] = { "Primary", Vector( 0.1, 0, 0 ), Angle( 0, -90, 0 ) },
}

COMPONENT.ElementGroups = {
	["ON"] = { 1 },
}

local sequence = Photon2.SequenceBuilder.New

COMPONENT.Segments = {
	Mesh = {
		Frames = {
			[1] = "ON",
		},
		Sequences = {
			["ON"] = { 1 },
			["ON:A"] = { 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, },
			["ON:B"] = { 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 0, },
		}
	},
}

COMPONENT.Inputs = {
	["Emergency.Warning"] = {
		["MODE3"] = {
			Mesh = "ON",
		},
	}
}