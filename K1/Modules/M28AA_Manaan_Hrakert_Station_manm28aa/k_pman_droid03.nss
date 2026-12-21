#include "k_inc_utility"
#include "k_inc_gen_early"

void main() {
	int nSpikeCost = UT_DeterminesItemCost(10, 0);
	int nIndex = 1;
	object oDroid;
	UT_RemoveComputerSpikes(nSpikeCost);
	UT_SetPlotBooleanFlag(OBJECT_SELF, 5, 1);
	UT_MakeFriendly1("man28_pdroid");
	UT_MakeFriendly2("man28_turret01");
	oDroid = GetNearestObjectByTag("man28_pdroid", OBJECT_SELF, 1);
	while (GetIsObjectValid(oDroid)) {
		AssignCommand(oDroid, GN_DetermineCombatRound(OBJECT_INVALID));
		DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(4003, 0), oDroid, 0.0));
		(nIndex++);
		oDroid = GetNearestObjectByTag("man28_pdroid", OBJECT_SELF, nIndex);
	}
	nIndex = 1;
	oDroid = GetNearestObjectByTag("man28_turret01", OBJECT_SELF, 1);
	while (GetIsObjectValid(oDroid)) {
		AssignCommand(oDroid, GN_DetermineCombatRound(OBJECT_INVALID));
		(nIndex++);
		oDroid = GetNearestObjectByTag("man28_turret01", OBJECT_SELF, nIndex);
	}
}
