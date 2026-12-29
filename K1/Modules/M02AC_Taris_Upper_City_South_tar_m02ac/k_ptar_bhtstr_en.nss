#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetFirstPC() == oEntering) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SignalEvent(GetObjectByTag("BountyHunt022", 0), EventUserDefined(2000));
	}
}
