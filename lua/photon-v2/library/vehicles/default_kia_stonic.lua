if (Photon2.ReloadVehicleFile()) then return end
local VEHICLE = Photon2.LibraryVehicle()

VEHICLE.Title 		= "2024 Kia Stonic GT"
VEHICLE.Vehicle		= "mightstonic"

VEHICLE.Default	= true

VEHICLE.Equipment = {
	{
		Category = "Standard Lighting",
		Options = {
			{
				Option = "Default",
				VirtualComponents = {
					{
						Component = "photon_standard_stonic",
						--no wee woos on base model
						Inputs = {
						}
					}
				}
			}
		}
	}
}