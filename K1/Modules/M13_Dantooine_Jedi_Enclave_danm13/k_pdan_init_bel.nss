#include "k_inc_dan"

void main() {
	object oEntering = GetEnteringObject();
	object oDan13_belaya = GetObjectByTag("dan13_belaya", 0);
	if (GetIsPC(oEntering)) {
		if (GetIsObjectValid(oDan13_belaya)) {
			if ((UT_GetTalkedToBooleanFlag(oDan13_belaya) == 0)) {
				SignalEvent(oDan13_belaya, EventUserDefined(10));
			}
		}
	}
}
