#include "k_inc_utility"

void main() {
	if (((GetEnteringObject() == GetPartyMemberByIndex(0)) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetGlobalBoolean("K_STA_SPAWNER", 1);
		SetGlobalNumber("K_STA_HORDE", 0);
	}
}
