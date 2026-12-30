#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	UT_RemoveRepairParts(UT_DeterminesItemCost(nParam1, 5));
}
