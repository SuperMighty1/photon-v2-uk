if (Photon2.ReloadComponentFile()) then return end
local COMPONENT = Photon2.LibraryComponent() --[[@as PhotonLibraryComponent]]

COMPONENT.Author = "Photon"
COMPONENT.Credits = {
	Vehicle = "SuperMighty",
    Code = "Mighters"
}

COMPONENT.Title = "2024 Kia Stonic GT"
COMPONENT.Category = "Vehicle"
COMPONENT.IsVirtual = true

COMPONENT.Flags = {
	AutomaticHeadlights = false
}

COMPONENT.Templates = {
	["Mesh"] = {
		Mesh_static = {
			Model = "models/mighters/lights/gt/stonic_gt.mdl",
			IntensityGainFactor = 10,
			IntensityLossFactor = 10,
            Scale = 1.3,
		},
	},
    ["2D"] = {
	}
}
COMPONENT.ElementStates = {
    ["Mesh"] = {
        ["~OFF"] = { Intensity = 0, IntensityTransitions = false },
        ["~OFF2"] = { Intensity = 0, IntensityTransitions = true },
		["BL"] = {
			Inherit = "B",
			Intensity = 1
		},
        ["~SW"] = {
            BloomColor = PhotonColor( 255, 195, 145 ):Blend( softWhite ):GetBlendColor(),
		    DrawColor = PhotonColor( 255, 245, 120 ):Blend( softWhite ):GetBlendColor(),
            Inherit = "SW",
            Intensity = 1,
            IntensityLoss = 100,
            IntensityTransitions = true,
        },
        ["~BR"] = {
            --BloomColor = PhotonColor( 255, 195, 145 ):Blend( softWhite ):GetBlendColor(),
		  --  DrawColor = PhotonColor( 255, 245, 120 ):Blend( softWhite ):GetBlendColor(),
            Inherit = "R",
            Intensity = 0.5,
            IntensityLoss = 100,
            IntensityTransitions = true,
        },
    },
}
COMPONENT.Elements = {
	[1] = { "Mesh_static", Vector( 0, 0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/stonic_gt/lights/running", DrawMaterial = "photon/common/glow_gradient_a" },
    [2] = { "Mesh_static", Vector( 0, 0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/stonic_gt/lights/turn1", DrawMaterial = "photon/common/glow_gradient_a" },
    [3] = { "Mesh_static", Vector( 0, 0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/stonic_gt/lights/turn2", DrawMaterial = "photon/common/glow_gradient_a" },
    [4] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/stonic_gt/lights/brake1", DrawMaterial = "photon/common/glow_gradient_a" },
    [5] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/stonic_gt/lights/brake2", DrawMaterial = "photon/common/glow_gradient_a" },
    [6] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/stonic_gt/lights/brake3", DrawMaterial = "photon/common/glow_gradient_a" },
    [7] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/stonic_gt/lights/turn3", DrawMaterial = "photon/common/glow_gradient_a" },
    [8] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/stonic_gt/lights/turn4", DrawMaterial = "photon/common/glow_gradient_a" },
    [9] = { "Mesh_static", Vector( 0, 0.2, 0 ), Angle( 0, -90, 0 ), "models/supermighty/stonic_gt/lights/low", DrawMaterial = "photon/common/glow_gradient_a" },

}

COMPONENT.StateMap = "[W] 1 9 [A] 2 3 7 8 [~BR] 4 5 6"
local sequence = Photon2.SequenceBuilder.New

COMPONENT.Segments = {
    ["DRL"] = {
        Frames = {
            [1] = "1",
        },
        Sequences = {
			["ON"] = { 1 },
        }
    },
    ["LEFT"] = {
        Frames = {
            [1] = "2 7",
        },
        Sequences = {
			["ON"] = sequence():Alternate( 1, 0, 9 ),
        }
    },
    ["RIGHT"] = {
        Frames = {
            [1] = "3 8",
        },
        Sequences = {
			["ON"] = sequence():Alternate( 1, 0, 9 ),
        }
    },
    ["BRAKE"] = {
        Frames = {
            [1] = "4 5",
            [2] = "[R] 4 5 6"
        },
        Sequences = {
			["ON"] = { 1 },
            ["ON2"] = { 2 },
        }
    },
    ["LOW"] = {
        Frames = {
            [1] = "9",
        },
        Sequences = {
			["ON"] = { 1 },
        }
    },
}

COMPONENT.Inputs = {
    ["Vehicle.Engine"] = {
		["ON"] = {
			DRL = "ON",
		},
	},
   ["Vehicle.Lights"] = {
       ["PARKING"] = {
        BRAKE = "ON",
       },
       ["HEADLIGHTS"] = {
        LOW = "ON",
        BRAKE = "ON",
       },
   },
   ["Vehicle.Signal"] = {
       ["LEFT"] = {
        LEFT = "ON",
       },
       ["RIGHT"] = {
        RIGHT = "ON",
       },
       ["HAZARD"] = {
        LEFT = "ON",
        RIGHT = "ON",
       },
   },
   ["Vehicle.Transmission"] = {
    },
   ["Vehicle.Brake"] = {
    ["BRAKE"] = {
        BRAKE = "ON2",
       },
    },
    ["Vehicle.HighBeam"] = {
    },
}