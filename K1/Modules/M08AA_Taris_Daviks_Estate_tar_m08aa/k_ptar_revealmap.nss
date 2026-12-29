#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(5, 0);
	UT_RemoveComputerSpikes(int1);
	SetGlobalBoolean("TAR_08AAREVEALED", 1);
	RevealMap([0.0,0.0,0.0], 0xFFFFFFFF);
}
