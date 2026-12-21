#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(nAmount);
	SetGlobalBoolean("DAN_SSENT", 1);
	int int3 = 1;
	object oNearestDan16_sent1 = GetNearestObjectByTag("dan16_sent1", OBJECT_SELF, 1);
	while (GetIsObjectValid(oNearestDan16_sent1)) {
		DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(4003, 0), oNearestDan16_sent1, 0.0));
		(int3++);
		oNearestDan16_sent1 = GetNearestObjectByTag("dan16_sent1", OBJECT_SELF, int3);
	}
}
