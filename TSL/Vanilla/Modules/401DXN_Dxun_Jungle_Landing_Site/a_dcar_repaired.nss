#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(4, 5);
	UT_RemoveRepairParts(nAmount);
	int nLevel = GetHitDice(GetFirstPC());
	GiveXPToCreature(GetFirstPC(), (nLevel * 15));
}
