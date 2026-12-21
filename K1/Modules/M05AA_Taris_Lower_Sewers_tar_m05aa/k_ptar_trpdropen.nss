#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		Db_PostString("UNLOCKING DOOR", 5, 5, 5.0);
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetLocked(GetObjectByTag("ptar_trapdoor", 0), 0);
	}
}
