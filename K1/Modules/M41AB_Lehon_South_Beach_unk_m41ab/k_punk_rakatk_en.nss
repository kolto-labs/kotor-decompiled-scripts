#include "k_inc_utility"
#include "k_inc_generic"

int sub3();

int sub3() {
	return (GetGlobalNumber("unk_redvill") == 99);
}

void main() {
	object oEntering = GetEnteringObject();
	object oAreaObject;
	if (GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
		while (GetIsObjectValid(oAreaObject)) {
			if ((GetTag(oAreaObject) == "RedRakata421") && (!sub3())) {
				ChangeToStandardFaction(oAreaObject, 2);
			}
			oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
		}
	}
}
