#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SignalEvent(GetObjectByTag("Drunk021", 0), EventUserDefined(2000));
	}
}
