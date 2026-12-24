if (Photon2.ReloadComponentFile()) then return end
local COMPONENT = Photon2.LibraryComponent() --[[@as PhotonLibrarySirenComponent]]

COMPONENT.Class = "Siren"

COMPONENT.Author = "Photon"

COMPONENT.Credits = {
	Model = "SGM",
	Code = "Mighters",
}

COMPONENT.Siren = "standby_rsg_mcs_mixx"

COMPONENT.Category = "Siren"

COMPONENT.PrintName = "Sena Police Siren"

COMPONENT.Model = "models/sentry/props/whelensa315p_mountb.mdl"

COMPONENT.Templates = {
	["Sound"] = { Tone = {} }
}

COMPONENT.StateMap = "[ON] 1 2 3 4 5 6 7 8 9 10"

COMPONENT.Elements = {
	[1] = { "Tone", Tone = "T1" },
	[2] = { "Tone", Tone = "T2" },
	[3] = { "Tone", Tone = "T3" },
	[4] = { "Tone", Tone = "T4" },
	[5] = { "Tone", Tone = "T5" },
	[6] = { "Tone", Tone = "T6" },
	[7] = { "Tone", Tone = "T7" },
	[8] = { "Tone", Tone = "T8" },
	[9] = { "Tone", Tone = "AIR" },
	[10] = { "Tone", Tone = "MAN" },
}

COMPONENT.Segments = {
	Siren = {
		Frames = { "1", "2", "3", "4", "5", "6", "7", "8", "9", "10" },
		Sequences = {
			["T1"] = { 1 },
			["T2"] = { 2 },
			["T3"] = { 3 },
			["T4"] = { 4 },
			["T5"] = { 5 },
			["T6"] = { 6 },
			["T7"] = { 7 },
			["T8"] = { 8 },
			["AIR"] = { 9 },
			["MAN"] = { 10 },
		}
	}
}

COMPONENT.InputPriorities = {
	["Virtual.SirenOverride"] = 52,
	["Virtual.Rumbler"] = 53
}

COMPONENT.VirtualOutputs = {
	["Virtual.SirenOverride"] = {
		{
			Mode = "MANOVRD",
			Conditions = {
				["Emergency.Siren"] = { "T1", "T2", "T3", "T4" },
				["Emergency.SirenOverride"] = { "MAN" }
			}
		}
	},
	["Virtual.Rumbler"] = {
		{
			Mode = "RT1",
			Conditions = {
				["Emergency.Siren"] = { "T1" },
				["Emergency.Auxiliary"] = { "MODE1" },
			}
		},
		{
			Mode = "RT2",
			Conditions = {
				["Emergency.Siren"] = { "T2" },
				["Emergency.Auxiliary"] = { "MODE1" },
			}
		},
		{
			Mode = "RT3",
			Conditions = {
				["Emergency.Siren"] = { "T3" },
				["Emergency.Auxiliary"] = { "MODE1" },
			}
		},
		{
			Mode = "RT4",
			Conditions = {
				["Emergency.Siren"] = { "T4" },
				["Emergency.Auxiliary"] = { "MODE1" },
			}
		},
	}
}

COMPONENT.Inputs = { 
	["Emergency.Siren"] = {
		["T1"] = { Siren = "T1" },
		["T2"] = { Siren = "T2" },
		["T3"] = { Siren = "T3" },
		["T4"] = { Siren = "T4" },
	},
	["Emergency.SirenOverride"] = {
		["AIR"] = { Siren = "AIR" },
		["MAN"] = { Siren = "MAN" },
	},
	["Virtual.SirenOverride"] = {
		["MANOVRD"] = { Siren = "T3" }
	},
	["Virtual.Rumbler"] = {
		["RT1"] = { Siren = "T5" },
		["RT2"] = { Siren = "T6" },
		["RT3"] = { Siren = "T7" },
		["RT4"] = { Siren = "T8" },
	}
}