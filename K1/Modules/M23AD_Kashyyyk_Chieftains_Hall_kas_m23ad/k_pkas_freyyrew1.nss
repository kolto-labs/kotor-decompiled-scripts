#include "k_inc_kas"

int StartingConditional() {
	if (((GetFreyyrMadLocal() == 0) && ((GetZaalbarMadLocal() == 0) || (IsNPCPartyMember(8) == 0)))) {
		return 1;
	}
	else {
		return 0;
	}
}
