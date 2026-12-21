#include "k_inc_tat"

int StartingConditional() {
	if ((GetTwoAskedAboutSelfLocal() == 0)) {
		SetTwoAskedAboutSelfLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}
