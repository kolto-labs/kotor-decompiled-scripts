#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(nAmount);
	SetGlobalBoolean("UNK_NC", 1);
	int int3 = 1;
	object oNearestUnk44_sithptlb = GetNearestObjectByTag("unk44_sithptla", OBJECT_SELF, 1);
	while (GetIsObjectValid(oNearestUnk44_sithptlb)) {
		DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(4003, 0), oNearestUnk44_sithptlb, 0.0));
		(int3++);
		oNearestUnk44_sithptlb = GetNearestObjectByTag("unk44_sithptla", OBJECT_SELF, int3);
	}
	int3 = 1;
	oNearestUnk44_sithptlb = GetNearestObjectByTag("unk44_sithptlb", OBJECT_SELF, 1);
	while (GetIsObjectValid(oNearestUnk44_sithptlb)) {
		DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(4003, 0), oNearestUnk44_sithptlb, 0.0));
		(int3++);
		oNearestUnk44_sithptlb = GetNearestObjectByTag("unk44_sithptlb", OBJECT_SELF, int3);
	}
}
