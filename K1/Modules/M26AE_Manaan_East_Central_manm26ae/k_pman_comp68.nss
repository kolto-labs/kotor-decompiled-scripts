#include "k_inc_utility"

int StartingConditional() {
	if ((UT_ReturnSpikePartAmount(0) >= 100)) {
		return 1;
	}
	return 0;
}
