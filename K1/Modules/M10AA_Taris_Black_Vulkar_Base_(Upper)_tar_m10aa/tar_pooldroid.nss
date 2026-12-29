#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(5, 5);
	UT_RemoveRepairParts(int1);
	SetGlobalBoolean("tar_pooldroid", 1);
	ChangeToStandardFaction(OBJECT_SELF, 2);
}
