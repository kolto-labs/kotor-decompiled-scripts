#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetIsPC(oEntering) && (GetGlobalNumber("LEV_ELEVATOR") == 1)) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		BarkString(OBJECT_SELF, 16510);
	}
}
