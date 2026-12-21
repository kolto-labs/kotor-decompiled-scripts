#include "k_inc_kas"

void main() {
	object oPC = GetFirstPC();
	SetWorrroznorRewardLocal(1);
	GiveGoldToCreature(oPC, 100);
}
