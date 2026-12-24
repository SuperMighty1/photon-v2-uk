if (Photon2.ReloadComponentFile()) then return end
local COMPONENT = Photon2.LibraryComponent() --[[@as PhotonLibraryComponent]]

COMPONENT.Author = "Photon"
COMPONENT.Credits = {
	Vehicle = "SuperMighty",
	Code = "Schmal"
}

COMPONENT.Title = "2025 Kia xCeed"
COMPONENT.Category = "Vehicle"
COMPONENT.IsVirtual = true

COMPONENT.Flags = {
	AutomaticHeadlights = true
}

COMPONENT.Templates = {
	["Mesh"] = {
		Mesh_static = {
			Model = "models/mighters/mesh/25_xceed_meshlights.mdl",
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
    ["2D"] = {
		Light_invis = {
			Shape = PhotonMaterial.GenerateLightQuad("models/supermighty/kia_xceed/lights/2d/ceed_tail.png").MaterialName,
			Detail = PhotonMaterial.GenerateLightQuad("models/supermighty/kia_xceed/lights/2d/ceed_tail.png").MaterialName,
			--Bloom = PhotonMaterial.GenerateBloomQuad("photon/lights/sm_whe_lib_ii_primary_bloom.png").MaterialName,
			Width = 1.6,
			Height = 1.1,
			Scale = .1,
            Intensity = 1
		},
        Light_invis2 = {
			Shape = PhotonMaterial.GenerateLightQuad("models/supermighty/kia_xceed/lights/2d/ceed_tail_flat.png").MaterialName,
			Detail = PhotonMaterial.GenerateLightQuad("models/supermighty/kia_xceed/lights/2d/ceed_tail_flat.png").MaterialName,
			--Bloom = PhotonMaterial.GenerateBloomQuad("photon/lights/sm_whe_lib_ii_primary_bloom.png").MaterialName,
			Width = 1.7,
			Height = 1.4,
			Scale = .1,
            Intensity = 1
		},
        Light_invis3 = {
			Shape = PhotonMaterial.GenerateLightQuad("models/supermighty/kia_xceed/lights/2d/ceed_tail.png").MaterialName,
			Detail = PhotonMaterial.GenerateLightQuad("models/supermighty/kia_xceed/lights/2d/ceed_tail.png").MaterialName,
			--Bloom = PhotonMaterial.GenerateBloomQuad("photon/lights/sm_whe_lib_ii_primary_bloom.png").MaterialName,
			Width = 2,
			Height = 1.7,
			Scale = .1,
            Intensity = 1
		},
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
            Intensity = 0.55,
            IntensityLoss = 100,
            IntensityTransitions = true,
        },
    },
    ["2D"] = {
        ["~R1"] = {
            --BloomColor = PhotonColor( 255, 195, 145 ):Blend( softWhite ):GetBlendColor(),
		  --  DrawColor = PhotonColor( 255, 245, 120 ):Blend( softWhite ):GetBlendColor(),
            Inherit = "R",
            Intensity = 0.4,
            IntensityLoss = 100,
            IntensityTransitions = true,
        },
    }
}
COMPONENT.Elements = {
	[1] = { "Mesh_static", Vector( 0, 0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/fturn_l", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [2] = { "Mesh_static", Vector( 0, 0.1, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/rturn_l", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [3] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/brake_1", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [4] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/brake_2", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [5] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/glow_l", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [6] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/glow_r", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [7] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_l1", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [8] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_l2", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [9] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_l3", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [10] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_l4", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [11] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_l5", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [12] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_l6", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [13] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/glow_l2", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [14] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_r1", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [15] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_r2", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [16] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_r3", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [17] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_r4", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [18] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_r5", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [19] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/turn_r6", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [20] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/glow_r2", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [21] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/brake_3", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [22] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/reverse_r", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [23] = { "Mesh_static", Vector( 0, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/low_beam", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [24] = { "Projected", Vector(-37, 92, 42), Angle(20,00,0), FarZ = 600, },
	[25] = { "Projected", Vector(37, 92, 42), Angle(20,0,0), FarZ = 600, },
    [26] = { "Mesh_static", Vector( 0.02, 0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/mirror_l", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [27] = { "Mesh_static", Vector( -0.02, 0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/mirror_r", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [28] = { "Mesh_static", Vector( -0.02, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/glow_l", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [29] = { "Mesh_static", Vector( -0.02, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/glow_r", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [30] = { "Mesh_static", Vector( -0.02, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/glow_l2", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    [31] = { "Mesh_static", Vector( -0.02, -0.02, 0 ), Angle( 0, -90, 0 ), "models/supermighty/kia_xceed/lights/glow_r2", DrawMaterial = "models/supermighty/kia_xceed/lights/glow", Brightness = 2 },
    

}

COMPONENT.StateMap = "[~R1] 58 59 [W] 1 2 22 23 24 25 [~R] 3 4 5 6 7 8 9 10 11 12 28 29 30 31 [R] 21 [A] 26 27"

local sequence = Photon2.SequenceBuilder.New

COMPONENT.Segments = {
    ["RGlow"] = {
        Frames = {
            [1] = "28 29",
        },
        Sequences = {
            ON = {
                1
            },
        }
    },
    ["LTurn"] = {
        Frames = {
            [1] = "[A] 7",
            [2] = "[A] 7 8",
            [3] = "[A] 7 8 9",
            [4] = "[A] 7 8 9 10",
            [5] = "[A] 7 8 9 10 11",
            [6] = "[A] 7 8 9 10 11 12",
            [7] = "[~R] 7 8 9 10 11 12 30"
        },
        Sequences = {
            ON = sequence():Sequential( 1, 6 ):Hold( 10 ),
            OFF = {
                0
            },
            HOLD = {
                7
            }
        }
    },
    ["RTurn"] = {
        Frames = {
            [1] = "[A] 14",
            [2] = "[A] 14 15",
            [3] = "[A] 14 15 16",
            [4] = "[A] 14 15 16 17",
            [5] = "[A] 14 15 16 17 18",
            [6] = "[A] 14 15 16 17 18 19",
            [7] = "[~R] 14 15 16 17 18 19 31"
        },
        Sequences = {
            ON = sequence():Sequential( 1, 6 ):Hold( 10 ),
            OFF = {
                0
            },
            HOLD = {
                7
            },
        }
    },
    ["Brake_L"] = {
        Frames = {
            [0] = "[~OFF] 3",
            [1] = "3 ",
            [2] = "[R] 3",
        },
        Sequences = {
            ON = {
                1
            },
            BRAKE = {
                2
            },
        }
    },
    ["Mirror_R"] = {
        Frames = {
            [0] = "[~OFF] 26",
            [1] = "26",
        },
        Sequences = {
            ON = sequence():Alternate( 1, 0, 11 ),
            OFF = {
            },
        }
    },
    ["Mirror_L"] = {
        Frames = {
            [0] = "[~OFF] 27",
            [1] = "27",
        },
        Sequences = {
            ON = sequence():Alternate( 1, 0, 11 ),
            OFF = {
            },
        }
    },
     ["Brake_T"] = {
        Frames = {
            [1] = "21",
        },
        Sequences = {
            BRAKE = {
                1
            },
        }
    },
    ["Reverse"] = {
        Frames = {
            [1] = "22",
        },
        Sequences = {
            ON = {
                1
            },
        }
    },
    ["LOW"] = {
        Frames = {
            [1] = "23 24 25",
        },
        Sequences = {
            ON = {
                1
            },
        }
    },
    ["Brake_R"] = {
        Frames = {
            [0] = "[~OFF] 4",
            [1] = "4 ",
            [2] = "[R] 4 ",
        },
        Sequences = {
            ON = {
                1
            },
            BRAKE = {
                2
            },
        }
    },
    ["Marker_R"] = {
        Frames = {
            [0] = "[~OFF] 1",
            [1] = "1",
        },
        Sequences = {
            ON = {
                1
            },
            OFF = {
            },
        }
    },
    ["Marker_L"] = {
        Frames = {
            [0] = "[~OFF] 2",
            [1] = "2",
        },
        Sequences = {
            ON = {
                1
            },
            OFF = {
            },
        }
    },
    ["Turn_R"] = {
        Frames = {
            [0] = "[~OFF] 1",
            [1] = "[A] 1",
        },
        Sequences = {
            ON = sequence():Alternate( 1, 0, 11 ),
            OFF = {
            },
        }
    },
     ["Turn_L"] = {
        Frames = {
            [0] = "[~OFF] 2",
            [1] = "[A] 2",
        },
        Sequences = {
            ON = sequence():Alternate( 1, 0, 11 ),
            OFF = {
            },
        }
    },
}

COMPONENT.Inputs = {
   ["Vehicle.Lights"] = {
       ["PARKING"] = {
        Marker_L = "ON",
        Marker_R = "ON",
        Brake_L = "ON",
        Brake_R = "ON",
        LTurn = "HOLD",
        RTurn = "HOLD",
        RGlow = "ON",
       },
       ["HEADLIGHTS"] = {
        LOW = "ON",
        Brake_L = "ON",
        Brake_R = "ON",
        LTurn = "HOLD",
        RTurn = "HOLD",
        RGlow = "ON",
       },
       ["DRL"] = {
        Marker_L = "ON",
        Marker_R = "ON",
       },
   },
   ["Vehicle.Signal"] = {
       ["LEFT"] = {
         Marker_L = "OFF",
         Turn_L = "ON",
        LTurn = "ON",
        Mirror_L = "ON",
       },
       ["RIGHT"] = {
         Marker_R = "OFF",
         Turn_R = "ON",
         RTurn = "ON",
         Mirror_R = "ON",
       },
       ["HAZARD"] = {
        Marker_L = "OFF",
         Turn_L = "ON",
        Marker_R = "OFF",
         Turn_R = "ON",
        LTurn = "ON",
        RTurn = "ON",
        Mirror_R = "ON",
        Mirror_L = "ON",
       },
   },
   ["Vehicle.Transmission"] = {
    ["REVERSE"] = {
        Reverse = "ON",
        }
    },
   ["Vehicle.Brake"] = {
    ["BRAKE"] = {
    Brake_L = "BRAKE",
    Brake_R = "BRAKE",
    Brake_T = "BRAKE",
    },
    },
    ["Vehicle.HighBeam"] = {
        ["HIGH_BEAMS"] = {
        }
    },
}