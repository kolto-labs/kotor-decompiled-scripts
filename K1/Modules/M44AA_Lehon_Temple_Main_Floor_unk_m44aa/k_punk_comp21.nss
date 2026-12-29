#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(int1);
	SetGlobalBoolean("UNK_NCD", 1);
	UT_MakeNeutral("unk44_sithptla");
	UT_MakeNeutral("unk44_sithptlb");
}
