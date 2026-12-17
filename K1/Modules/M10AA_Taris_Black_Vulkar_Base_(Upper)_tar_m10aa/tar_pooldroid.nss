#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(5, 5);
	UT_RemoveRepairParts(nAmount);
	SetGlobalBoolean("tar_pooldroid", 1);
	ChangeToStandardFaction(OBJECT_SELF, 2);
}
