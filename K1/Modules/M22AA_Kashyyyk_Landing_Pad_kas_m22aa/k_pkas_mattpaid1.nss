#include "k_inc_kas"

void main() {
	object oPC = GetFirstPC();
	GiveGoldToCreature(oPC, 500);
	SetMattonGaveReward(1);
}
