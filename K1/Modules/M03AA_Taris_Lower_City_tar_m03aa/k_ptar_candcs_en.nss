#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oCanderous032 = GetObjectByTag("canderous032", 0);
	object oBlackVulka035 = GetObjectByTag("BlackVulka035", 0);
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SignalEvent(oCanderous032, EventUserDefined(3000));
	}
}
