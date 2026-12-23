#include "k_inc_tat"

int StartingConditional() {
	if (((GetBanthaFollowLocal() == 1) && (GetBanthaLuredLocal() == 0))) {
		return 1;
	}
	else {
		return 0;
	}
}
