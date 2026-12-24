if (Photon2.ReloadComponentFile()) then return end
local COMPONENT = Photon2.LibraryComponent() --[[@as PhotonLibraryComponent]]

COMPONENT.Author = "Photon"
COMPONENT.Credits = {
	Vehicle = "SuperMighty",
	Code = "Schmal"
}

COMPONENT.Title = "2025 MG ZS"
COMPONENT.Category = "Vehicle"
COMPONENT.IsVirtual = true

COMPONENT.Materials = {
    ["models/supermighty/25_zs/glass_nm"] = {
        EmissiveRefract = true,
        EmissiveRefractTint = Vector( 1, 1, 1 )
    },
}

COMPONENT.Templates = {
	["Mesh"] = {
		Mesh_static = {
			Model = "models/mighters/mesh/25_zs_lights.mdl",
			IntensityGainFactor = 10,
			IntensityLossFactor = 10,
            Scale = 1.0,
		},
	},
    ["Projected"] = {
		Projected = {
			FOV = 80,
			Texture = "effects/flashlight/soft",
			NearZ = 4,
			FarZ = 2000,
			Brightness = 3,
			IntensityGainFactor = 12,
			IntensityLossFactor = 6,
			DeactivationState = "~OFF",
		}
	},
}
COMPONENT.ElementStates = {
    ["Mesh"] = {
        ["~OFF"] = { Intensity = 0, IntensityTransitions = false },
        ["~OFF2"] = { Intensity = 0, IntensityTransitions = true },
		["BL"] = {
			Inherit = "B",
			Intensity = 10000
		},
        ["~SW"] = {
            Inherit = "W",
            Intensity = 1,
            IntensityLoss = 100,
            IntensityTransitions = true,
        },
        ["~R"] = {
            --BloomColor = PhotonColor( 255, 195, 145 ):Blend( softWhite ):GetBlendColor(),
		  --  DrawColor = PhotonColor( 255, 245, 120 ):Blend( softWhite ):GetBlendColor(),
            Inherit = "R",
            Intensity = 0.8,
            IntensityLoss = 100,
            IntensityTransitions = true,
        },
    },
}
COMPONENT.Elements = {
	[1] = { "Mesh_static", Vector( 0, 0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/drl_right", },
    [2] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/run_left", DrawMaterial = "photon/lights/zs_bloom1"  },
    [3] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/run_right", DrawMaterial = "photon/lights/zs_bloom1" },
    [4] = { "Mesh_static", Vector( 0, 0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/fturn_right", },
    [5] = { "Mesh_static", Vector( 0, 0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/fturn_left", },
    [6] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/rturn_left", DrawMaterial = "photon/lights/zs_bloom0" },
    [7] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/rturn_right", DrawMaterial = "photon/lights/zs_bloom0" },
    [8] = { "Mesh_static", Vector( -0.1, 0, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/mirror1", },
    [9] = { "Mesh_static", Vector( 0.1, 0, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/mirror2", },
    [10] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/brake", DrawMaterial = "photon/lights/zs_bloom0" },
    [11] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/brake_top", DrawMaterial = "photon/lights/zs_bloom0" },
    [12] = { "Mesh_static", Vector( 0, -0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/rev", DrawMaterial = "photon/lights/zs_bloom0" },
    [13] = { "Mesh_static", Vector( 0, 0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/hlight_left", },
    [14] = { "Mesh_static", Vector( 0, 0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/25_zs/lights/hlight_right", },
    [15] = { "Projected", Vector(-37, 92, 42), Angle(20,00,0), FarZ = 600, },
	[16] = { "Projected", Vector(37, 92, 42), Angle(20,0,0), FarZ = 600, },
    [17] = { "Projected", Vector(-37, 92, 42), Angle(0,00,0), FarZ = 800, },
	[18] = { "Projected", Vector(37, 92, 42), Angle(0,0,0), FarZ = 800, },

}

COMPONENT.StateMap = "[W] 1 13 14 15 16 17 18 [SW] 12 [R] 2 3 10 11 [A] 4 5 6 7 8 9"

local sequence = Photon2.SequenceBuilder.New

COMPONENT.Segments = {
    ["HIGHBEAM"] = {
        Frames = {
            [1] = "17 18",
        },
        Sequences = {
            ON = {
                1
            }
        }
    },
    ["HEADLIGHT"] = {
        Frames = {
            [1] = "13 14 15 16",
        },
        Sequences = {
            ON = {
                1
            }
        }
    },
    ["DRL"] = {
        Frames = {
            [1] = "1",
        },
        Sequences = {
            ON = {
                1
            }
        }
    },
    ["RUN"] = {
        Frames = {
            [1] = "2 3",
        },
        Sequences = {
            ON = {
                1
            }
        }
    },
    ["LEFT"] = {
        Frames = {
            [1] = "4 6 8",
        },
        Sequences = {
        ON = sequence():Alternate( 1, 0, 9 ),
        },
    },
    ["RIGHT"] = {
        Frames = {
            [1] = "5 7 9",
        },
        Sequences = {
        ON = sequence():Alternate( 1, 0, 9 ),
        },
    },
    ["BRAKE"] = {
        Frames = {
            [1] = "10 11 2 3",
        },
        Sequences = {
            ON = {
                1
            }
        }
    },
    ["REV"] = {
        Frames = {
            [1] = "12",
        },
        Sequences = {
            ON = {
                1
            }
        }
    },
}

COMPONENT.Inputs = {
   ["Vehicle.Lights"] = {
       ["PARKING"] = {
        ["DRL"] = "ON",
        ["RUN"] = "ON",
       },
       ["HEADLIGHTS"] = {
        ["DRL"] = "ON",
        ["HEADLIGHT"] = "ON",
        ["RUN"] = "ON",
       },
       ["DRL"] = {
        ["DRL"] = "ON",
       },
   },
   ["Vehicle.Signal"] = {
       ["LEFT"] = {
        ["LEFT"] = "ON",
       },
       ["RIGHT"] = {
        ["RIGHT"] = "ON",
       },
       ["HAZARD"] = {
        ["LEFT"] = "ON",
        ["RIGHT"] = "ON",
       },
   },
  ["Vehicle.Engine"] = {
		["ON"] = {
			DRL = "ON",
		},
	},
   ["Vehicle.Transmission"] = {
    ["REVERSE"] = {
        ["REV"] = "ON",
        }
    },
   ["Vehicle.Brake"] = {
    ["BRAKE"] = {
        ["BRAKE"] = "ON",
    },
    },
    ["Vehicle.HighBeam"] = {
        ["HIGH_BEAMS"] = {
            ["HIGHBEAM"] = "ON",
        }
    },
}