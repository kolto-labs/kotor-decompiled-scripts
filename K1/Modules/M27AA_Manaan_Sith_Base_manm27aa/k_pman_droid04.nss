#include "k_inc_utility"

void main() {
	int nSpikeCost = UT_DeterminesItemCost(8, 0);
	UT_RemoveComputerSpikes(nSpikeCost);
	SetGlobalBoolean("MAN_RDROID", 1);
	UT_MakeNeutral("man27_room2");
}
