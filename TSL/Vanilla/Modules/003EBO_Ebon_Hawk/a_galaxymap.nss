#include "k_inc_hawk"

void main() {
	if (GetGlobalNumber("003EBO_Atton_Talk") <= 4) {
		object oPC = GetFirstPC();
		AssignCommand(oPC, ClearAllActions());
		AssignCommand(OBJECT_SELF, ActionStartConversation(oPC, "galaxy", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		return;
	}
	else {
		if (GetGlobalNumber("003EBO_RETURN_DEST") == 4) {
			if (GetGlobalNumber("502OND_End_First") == 0) {
				object oPC2 = GetFirstPC();
				AssignCommand(oPC2, ClearAllActions());
				AssignCommand(OBJECT_SELF, ActionStartConversation(oPC2, "galaxy2", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
				return;
			}
		}
		else {
			if (GetGlobalNumber("003_IN_COMBAT") == 1) {
				object oPC3 = GetFirstPC();
				AssignCommand(oPC3, ClearAllActions());
				AssignCommand(OBJECT_SELF, ActionStartConversation(oPC3, "galaxy", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
				return;
			}
		}
	}
	int int5 = 0;
	int5 = 0;
	while (int5 < 11) {
		SetPlanetAvailable(int5, 0);
		SetPlanetSelectable(int5, 0);
		(++int5);
	}
	if (GetGlobalNumber("900MAL_Open") == 1) {
		int5 = 0;
		while (int5 < 11) {
			{
				int int7 = int5;
				SetPlanetAvailable(int7, 1);
				if (int5 == 5) {
					SetPlanetSelectable(int7, 1);
				}
			}
			(int5++);
		}
	}
	else {
		if (GetGlobalNumber("262TEL_Escape_Telos") == 1) {
			int5 = 0;
			while (int5 < 11) {
				{
					int int9 = int5;
					if (int5 != 5) {
						SetPlanetAvailable(int9, 1);
					if (int5 != 8) {
						SetPlanetSelectable(int9, 1);
					}
					}
				}
				(int5++);
			}
			if (GetGlobalNumber("401DXN_Visited") == 0) {
				SetPlanetAvailable(1, 0);
				SetPlanetSelectable(1, 0);
			}
			else {
				SetPlanetSelectable(7, 0);
			}
		}
		else {
			SetPlanetAvailable(10, 1);
			SetPlanetSelectable(10, 1);
			SetPlanetAvailable(8, 1);
			SetPlanetSelectable(8, 0);
		}
	}
	SetPlanetAvailable(9, 0);
	SetPlanetSelectable(9, 0);
	SetPlanetAvailable(4, 0);
	SetPlanetSelectable(4, 0);
	SetPlanetAvailable(2, 0);
	SetPlanetSelectable(2, 0);
	int int11 = GetCurrentPlanet();
	if ((GetGlobalNumber("003EBO_BACKGROUND") == 8) || (GetGlobalNumber("003EBO_BACKGROUND") == 10)) {
		int11 = 2;
		SetPlanetAvailable(2, 1);
	}
	SetPlanetSelectable(int11, 0);
	ShowGalaxyMap(int11);
}
