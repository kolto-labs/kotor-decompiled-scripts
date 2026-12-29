#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

int StartingConditional() {
	if ((GetFreyyrUpsetLocal() == 1) && (IsNPCPartyMember(8) == FALSE)) {
		return 1;
	}
	else {
		return 0;
	}
}
