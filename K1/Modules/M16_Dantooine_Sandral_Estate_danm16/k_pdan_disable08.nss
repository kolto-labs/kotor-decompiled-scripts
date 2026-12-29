#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(int1);
	SetGlobalBoolean("DAN_CSENT", 1);
	int int3 = 1;
	object oNearestDan16_room2 = GetNearestObjectByTag("dan16_room2", OBJECT_SELF, 1);
	while (GetIsObjectValid(oNearestDan16_room2)) {
		DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(4003, 0), oNearestDan16_room2, 0.0));
		(int3++);
		oNearestDan16_room2 = GetNearestObjectByTag("dan16_room2", OBJECT_SELF, int3);
	}
}
