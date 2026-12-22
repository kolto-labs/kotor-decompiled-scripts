#include "k_inc_tat"

// GetStringByStrRef hotfix

void main() {

	object oPC = GetFirstPC();

	TakeGoldFromCreature(250, oPC, FALSE);
}
