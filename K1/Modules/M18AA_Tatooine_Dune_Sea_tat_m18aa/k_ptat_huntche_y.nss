#include "k_inc_tat"

int StartingConditional() {
	if ((GetAskedTanisForPaymentLocal() == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
