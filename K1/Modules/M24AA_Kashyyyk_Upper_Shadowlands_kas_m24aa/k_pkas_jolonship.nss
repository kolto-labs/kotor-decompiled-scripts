#include "k_inc_kas"

int StartingConditional() {
	if (((IsAvailableCreature(4) && (IsNPCPartyMember(4) == 0)) || (GetPlayerToldOfPoachersGlobal() == 1))) {
		return 1;
	}
	else {
		return 0;
	}
}
