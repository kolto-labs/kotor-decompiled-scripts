#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(nAmount);
	SetGlobalBoolean("MAN_SE", 1);
	int int3 = 1;
	object oNearestDrdmktwo = GetNearestObjectByTag("Drdmkfour", OBJECT_SELF, 1);
	while (GetIsObjectValid(oNearestDrdmktwo)) {
		DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(4003, 0), oNearestDrdmktwo, 0.0));
		(int3++);
		oNearestDrdmktwo = GetNearestObjectByTag("Drdmkfour", OBJECT_SELF, int3);
	}
	int3 = 1;
	oNearestDrdmktwo = GetNearestObjectByTag("Drdmktwo", OBJECT_SELF, 1);
	while (GetIsObjectValid(oNearestDrdmktwo)) {
		DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(4003, 0), oNearestDrdmktwo, 0.0));
		(int3++);
		oNearestDrdmktwo = GetNearestObjectByTag("Drdmktwo", OBJECT_SELF, int3);
	}
}
