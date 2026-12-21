#include "k_inc_utility"

void main() {
	int nSpikeCost = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(nSpikeCost);
	SetGlobalBoolean("UNK_NCD", 1);
	UT_StunDroids("unk44_sithptla");
	UT_StunDroids("unk44_sithptlb");
}
