#include "k_inc_utility"

void main() {
	UT_SetTalkedToBooleanFlag(GetObjectByTag("unk43_theone", 0), 1);
	CreateItemOnObject("AncientTome", GetFirstPC(), 1);
	SetGlobalBoolean("UNK_REDHOSTILE", 1);
}
