#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(nAmount);
	UT_SetPlotBooleanFlag(OBJECT_SELF, 4, 1);
	int int3 = 1;
	object oNearestMan28_pdroid2 = GetNearestObjectByTag("man28_pdroid2", OBJECT_SELF, 1);
	while (GetIsObjectValid(oNearestMan28_pdroid2)) {
		DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(4003, 0), oNearestMan28_pdroid2, 0.0));
		(int3++);
		oNearestMan28_pdroid2 = GetNearestObjectByTag("man28_pdroid2", OBJECT_SELF, int3);
	}
}
