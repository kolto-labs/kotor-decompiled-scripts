#include "k_inc_kas"

void main() {
	object oPC = GetFirstPC();
	object oEntering = GetEnteringObject();
	if ((GetGlobalBoolean("K_KAS_SWOOP_POINT_04") == 0)) {
		SetGlobalBoolean("K_KAS_SWOOP_POINT_04", 1);
	}
	if (((GetPoacherJobLocal() == 1) && (GetAngryTachLocal(OBJECT_SELF) == 0))) {
		object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
		while (GetIsObjectValid(oAreaObject)) {
			if ((GetTag(oAreaObject) == "kas25_tach")) {
				ChangeToStandardFaction(oAreaObject, 1);
			}
			oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
		}
		SetAngryTachLocal(1, OBJECT_SELF);
	}
	if (((GetPoacherJobLocal() == 0) && (GetAngryTachLocal(OBJECT_SELF) == 1))) {
		object object8 = GetFirstObjectInArea(OBJECT_INVALID, 1);
		while (GetIsObjectValid(object8)) {
			if ((GetTag(object8) == "kas25_tach")) {
				ChangeToStandardFaction(object8, 5);
			}
			object8 = GetNextObjectInArea(OBJECT_INVALID, 1);
		}
		SetAngryTachLocal(0, OBJECT_SELF);
	}
	AddJournalQuestEntry("kas22_starmap", 55, 0);
}
