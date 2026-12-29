#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nGlobal = GetGlobalNumber("PTAT_SPN_TUSKAN");
	Db_PostString(IntToString(nGlobal), 5, 8, 2.0);
	int nLocal = GetLocalNumber(OBJECT_SELF, 2);
	int int5 = 1;
	int int6;
	if ((nGlobal < 6)) {
		object oNearestTat18_tusken09 = GetNearestObjectByTag("tat18_tusken09", OBJECT_SELF, 2);
		object object3 = GetNearestObjectByTag("tat18_tusken09", OBJECT_SELF, 3);
		if (((!GetIsObjectValid(object3)) && GetIsObjectValid(oNearestTat18_tusken09))) {
			UT_RunCombatEncounter("tat18_tusken010", "pTat_Sand_Spawn", 1, 0.25, 1);
			(nGlobal++);
			Db_PostString(IntToString(nGlobal), 5, 10, 2.0);
			SetGlobalNumber("PTAT_SPN_TUSKAN", nGlobal);
		}
		else {
			if (((!GetIsObjectValid(object3)) && (!GetIsObjectValid(oNearestTat18_tusken09)))) {
				UT_RunCombatEncounter("tat18_tusken010", "pTat_Sand_Spawn", 2, 0.25, 1);
				nGlobal = (nGlobal + 2);
				Db_PostString(IntToString(nGlobal), 5, 10, 2.0);
				SetGlobalNumber("PTAT_SPN_TUSKAN", nGlobal);
			}
		}
	}
}
