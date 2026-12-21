#include "k_inc_tat"

int StartingConditional() {
	if ((GetTwoAskedAboutTatooineLocal() == 0)) {
		SetTwoAskedAboutTatooineLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}
