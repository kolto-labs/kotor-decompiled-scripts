#include "k_inc_tat"

int StartingConditional() {
	if (((GetGammoreansDeadGlobal() == 1) || (GetGammoreanGoneGlobal() == 1))) {
		return 1;
	}
	else {
		return 0;
	}
}
