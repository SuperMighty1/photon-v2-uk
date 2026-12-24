AddCSLuaFile()

ENT.Type = "anim"
ENT.Base = "base_glide_car"
ENT.PrintName = "2010 FPolice Interceptor"

ENT.GlideCategory = "Default"
ENT.ChassisModel = "models/mighters/new/peugeot_partner_2015.mdl"

function ENT:GetFirstPersonOffset( _, localEyePos )
    localEyePos[1] = localEyePos[1] + 5
    localEyePos[3] = localEyePos[3] + 7
    return localEyePos
end

if CLIENT then
	ENT.HornSound = ""
    ENT.CameraOffset = Vector( -270, 0, 38 )

    ENT.ExhaustOffsets = {
        { pos = Vector( -114, 24, -14 ) }
    }

    ENT.EngineSmokeStrips = {
        { offset = Vector( 115, 0, 2 ), angle = Angle(), width = 27 }
    }

    ENT.EngineFireOffsets = {
        { offset = Vector( 80, 0, 15 ), angle = Angle() }
    }

    ENT.Headlights = {
        -- { offset = Vector( 110, 28, 8 ) },
        -- { offset = Vector( 110, -28, 8 ) }
    }

    ENT.LightSprites = {
        -- { type = "headlight", offset = Vector( 105.3, 28.231, -0.089 ), dir = Vector( 1, 0, 0 ), size = 80 },
        -- { type = "headlight", offset = Vector( 105.3, -28.231, -0.089 ), dir = Vector( 1, 0, 0 ), size = 80 },

        -- { type = "brake", offset = Vector( -120.63, 34.363, 9 ), dir = Vector( -1, 0, 0 ), size = 80 },
        -- { type = "brake", offset = Vector( -120.63, -34.363, 9 ), dir = Vector( -1, 0, 0 ), size = 80 },

        -- { type = "taillight", offset = Vector( -120.63, 34.363, 9 ), dir = Vector( -1, 0, 0 ), size = 45 },
        -- { type = "taillight", offset = Vector( -120.63, -34.363, 9 ), dir = Vector( -1, 0, 0 ), size = 45 },

        -- { type = "reverse", offset = Vector( -124.59, 11.18, 6.972 ), dir = Vector( -1, 0, 0 ), size = 40 },
        -- { type = "reverse", offset = Vector( -124.59, -11.18, 6.972 ), dir = Vector( -1, 0, 0 ), size = 40 },

        -- -- Rear turn signals
        -- { type = "signal_left", offset = Vector( -120.63, 34.363, 9 ), dir = Vector( -0.7, 0.5, 0 ), color = Glide.DEFAULT_TURN_SIGNAL_COLOR },
        -- { type = "signal_right", offset = Vector( -120.63, -34.363, 9 ), dir = Vector( -0.7, -0.5, 0 ), color = Glide.DEFAULT_TURN_SIGNAL_COLOR },

        -- -- Front turn signals
        -- { type = "signal_left", offset = Vector( 108, 38, 3.5 ), dir = Vector( 0.7, 0.5, 0 ), color = color_white },
        -- { type = "signal_right", offset = Vector( 108, -38, 3.5 ), dir = Vector( 0.7, -0.5, 0 ), color = color_white }
    }

    ENT.ExhaustPopSound = ""

    function ENT:OnCreateEngineStream( stream )
        stream:LoadPreset( "police_cruiser" )
    end

  ---  function ENT:OnUpdateAnimations()
     ---   self:SetPoseParameter( "vehicle_steer", self:GetSteering() )
        ---self:SetPoseParameter( "vehicle_guage", self:GetEngineRPM()/5/7000 )
        ---self:SetPoseParameter( "vehicle_on", math.Clamp(self:GetEngineRPM(), 0, 0.1) )
        ---self:SetPoseParameter( "vehicle_speedo", self:GetVelocity():Length() * 0.0568182 * 0.75 )
        ---self:InvalidateBoneCache()
    ---end
end

if SERVER then
    ENT.SpawnPositionOffset = Vector( 0, 0, 40 )

    ENT.ChassisMass = 1200

    ENT.AirControlForce = Vector( 0.2, 0.1, 0.2 ) -- Roll, pitch, yaw
    ENT.AirMaxAngularVelocity = Vector( 100, 100, 150 ) -- Roll, pitch, yaw

    function ENT:GetGears()
        return {
            [-1] = 2.84, -- Reverse
            [0] = 0, -- Neutral (this number has no effect)
            [1] = 2.84,
            [2] = 1.56,
            [3] = 1.00,
            [4] = 0.7,
        }
    end

	function ENT:OnDriverExit()
		local keepOn = ((IsValid( self.lastDriver ) and self.lastDriver:KeyDown( IN_WALK )) or GetConVar( "ph2_engine_idle_enabled" ) == true)

		if not self.hasTheDriverBeenRagdolled and not keepOn then
			self:TurnOff()
		end

		self:SetIsHonking( false )
	end

    ENT.LightBodygroups = {

    }

    function ENT:GetSpawnColor()
        return Color( 255, 255, 255, 255 )
    end

    function ENT:InitializePhysics()
        self:SetSolid( SOLID_VPHYSICS )
        self:SetMoveType( MOVETYPE_VPHYSICS )
        self:PhysicsInit( SOLID_VPHYSICS, Vector( 5, 0, -15 ) )
		self:SetPos(self:GetPos() + self.SpawnPositionOffset)
    end

    function ENT:CreateFeatures()
        self:SetCounterSteer( 0.4 )
        self:SetDifferentialRatio( 0.6 )
        self:SetPowerDistribution( -1 )
        self:SetTransmissionEfficiency( 0.75 )
        self:SetSpringStrength( 800 )

        self:SetSideTractionMultiplier( 30 )
        self:SetForwardTractionMax( 2500 )
        self:SetSideTractionMax( 2400 )

        self:SetMinRPM( 600 )
        self:SetMaxRPM( 6250 )
        self:SetMaxRPMTorque( 5500 )
        self:SetBrakePower( 4500 )

        self:CreateSeat( Vector( -15.622, 19.278, -16.9 ), Angle( 0, 270, 0 ), Vector( -15, 80, 0 ), true )
        self:CreateSeat( Vector( -15.622, -19.278, -16.9 ), Angle( 0, 270, 0 ), Vector( -15, -80, 0 ), true )
        self:CreateSeat( Vector( -44, 19.278, -12.9 ), Angle( 0, 270, 10 ), Vector( -40, -80, 0 ), true )
        self:CreateSeat( Vector( -32, -19.278, -12.9 ), Angle( 0, 270, 10 ), Vector( -40, -80, 0 ), true )

        local height = 1
        -- Front left
        self:CreateWheel( Vector( 55.93, 29.5, -15.528 ), {
            model = "models/mighters/peugeot_partner_2015_wheel.mdl",
            modelAngle = Angle( 0, 0, 0 ),
            useModelSize = true,
            steerMultiplier = 1
        } )

        -- Front right
        self:CreateWheel( Vector( 55.93, -29.5, -15.528 ), {
            model = "models/mighters/peugeot_partner_2015_wheel.mdl",
            modelAngle = Angle( 0, 180, 0 ),
            useModelSize = true,
            steerMultiplier = 1
        } )

        -- Rear left
        self:CreateWheel( Vector( -44.450, 29.5, -15.528 ), {
            model = "models/mighters/peugeot_partner_2015_wheel.mdl",
            modelAngle = Angle( 0, 0, 0 ),
            useModelSize = true,
        } )

        -- Rear right
        self:CreateWheel( Vector( -44.450, -29.5, -15.528 ), {
            model = "models/mighters/peugeot_partner_2015_wheel.mdl",
            modelAngle = Angle( 0, 180, 0 ),
            useModelSize = true,
        } )

        --self:ChangeWheelRadius( 17 )
    end
end
