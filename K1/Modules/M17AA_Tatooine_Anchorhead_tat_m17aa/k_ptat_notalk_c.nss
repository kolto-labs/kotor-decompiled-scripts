#include "k_inc_tat"

int StartingConditional() {
	if ((GetForcedNoTalkLocal() == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
