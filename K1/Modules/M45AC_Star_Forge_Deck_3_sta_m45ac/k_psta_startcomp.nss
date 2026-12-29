#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	SetGlobalBoolean("STA_DROID_STAND", 1);
	SurrenderByFaction(1, 4);
	CancelCombat(oPC);
	ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "");
}
