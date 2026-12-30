#include "k_inc_utility"

void main() {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	SetLocalBoolean(GetObjectByTag("npc_berun", 0), 40, 1);
}
