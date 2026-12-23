#include "k_inc_tat_old"

int StartingConditional() {
	if ((GetMottaPaidThePlayerLocal() == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
