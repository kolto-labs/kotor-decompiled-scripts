#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	object oDarthmalak400 = GetObjectByTag("darthmalak400", 0);
	if ((GetCurrentHitPoints(GetFirstPC()) > 400)) {
	}
	if ((!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetLocked(GetObjectByTag("lev40_blastdoorf", 0), 0);
	}
}
