#include "k_inc_kas"

int StartingConditional() {
	if (((GetFreyyrUpsetLocal() == 1) && (IsNPCPartyMember(8) == 0))) {
		return 1;
	}
	else {
		return 0;
	}
}
