#include "k_inc_man_old"

void main() {
	SetQueedleGaveMoneyBackLocal(1);
	object oPC = GetFirstPC();
	GiveGoldToCreature(oPC, 500);
}
