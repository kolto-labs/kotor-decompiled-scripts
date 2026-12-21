#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(5, 0);
	UT_RemoveComputerSpikes(nAmount);
	SetGlobalBoolean("TAR_11AAREVEALED", 1);
	RevealMap([0.0,0.0,0.0], 0xFFFFFFFF);
}
