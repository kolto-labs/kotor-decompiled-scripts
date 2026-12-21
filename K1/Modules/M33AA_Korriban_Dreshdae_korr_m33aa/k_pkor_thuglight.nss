#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	UT_LightMed(oPC);
	GiveXPToCreature(oPC, 200);
}
