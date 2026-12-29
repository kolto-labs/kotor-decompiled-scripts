#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

int StartingConditional() {
	if ((GetFreyyrDeadGlobal() == 1) && (GetHelpedFreyyrGlobal() == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
