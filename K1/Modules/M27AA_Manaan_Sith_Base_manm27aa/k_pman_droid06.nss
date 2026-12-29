#include "k_inc_utility"

void main() {
	int int1 = UT_DeterminesItemCost(10, 0);
	UT_RemoveComputerSpikes(int1);
	SetGlobalBoolean("MAN_RDROID", 1);
	UT_MakeInsane("man27_room2");
}
