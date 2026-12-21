#include "k_inc_unk"

void main() {
	object oEntering = GetEnteringObject();
	object oAreaObject;
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
		while (GetIsObjectValid(oAreaObject)) {
			if (((GetTag(oAreaObject) == "RedRakata421") && (!UNK_GetRedRakataHostile()))) {
				ChangeToStandardFaction(oAreaObject, 2);
			}
			oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
		}
	}
}
