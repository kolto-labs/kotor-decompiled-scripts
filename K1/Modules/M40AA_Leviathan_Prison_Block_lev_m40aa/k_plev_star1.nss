#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(5, 0);
	UT_RemoveComputerSpikes(nAmount);
	SetGlobalBoolean("lev_starboardgas", 1);
}
