#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	int int1 = 0;
	object oAreaObject = GetFirstObjectInArea(OBJECT_SELF, 1);
	while (GetIsObjectValid(oAreaObject)) {
		if ((((GetStandardFaction(oAreaObject) == 1) || (GetStandardFaction(oAreaObject) == 3)) && (!GetIsDead(oAreaObject)))) {
			int1 = (int1 + 1);
		}
		oAreaObject = GetNextObjectInArea(OBJECT_SELF, 1);
	}
	return int1;
}

void main() {
	int int1 = GetGlobalBoolean("K_STA_SPAWNER");
	int nGlobal = GetGlobalNumber("K_STA_HORDE");
	object oNPC = GetPartyMemberByIndex(0);
	int int5 = (Random(10) + 1);
	string string1;
	if ((int5 == 1)) {
		string1 = "sta45b_trooper";
	}
	else {
		if (((int5 == 2) || (int5 == 3))) {
			string1 = "sta45b_troope001";
		}
		else {
			if (((int5 == 4) || (int5 == 5))) {
				string1 = "k_sta_sithtrpenc";
			}
			else {
				if ((int5 == 6)) {
					string1 = "sta45b_appren001";
				}
				else {
					if (((int5 == 7) || (int5 == 8))) {
						string1 = "sta45b_appren002";
					}
					else {
						string1 = "sta45b_apprentic";
					}
				}
			}
		}
	}
	if (((int1 == 1) && (!GetIsInConversation(oNPC)))) {
		if ((sub1() <= 4)) {
			if ((nGlobal < 9)) {
				object oNearestSTA_HORDE_SPAWN = GetNearestObjectByTag("STA_HORDE_SPAWN", oNPC, 1);
				object object5 = GetNearestObjectByTag("STA_HORDE_SPAWN", oNPC, 2);
				location location1 = GetLocation(object5);
				SetGlobalNumber("K_STA_HORDE", (nGlobal + 1));
				CreateObject(1, string1, location1, 0);
			}
		}
	}
}
