#include "k_inc_kas"

int StartingConditional() {
	if (((GetOpenForceFieldLocal() == 1) && IsNPCPartyMember(4))) {
		return 1;
	}
	else {
		return 0;
	}
}
