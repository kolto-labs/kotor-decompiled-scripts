#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(nAmount);
	SetGlobalBoolean("UNK_WG", 1);
	int int3 = 1;
	object oNearestWestroom = GetNearestObjectByTag("westroom", OBJECT_SELF, 1);
	while (GetIsObjectValid(oNearestWestroom)) {
		DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(4003, 0), oNearestWestroom, 0.0));
		(int3++);
		oNearestWestroom = GetNearestObjectByTag("westroom", OBJECT_SELF, int3);
	}
}
