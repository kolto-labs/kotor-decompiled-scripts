#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(4, 5);
	UT_RemoveRepairParts(int1);
	int nLevel = GetHitDice(GetFirstPC());
	GiveXPToCreature(GetFirstPC(), (nLevel * 15));
}
