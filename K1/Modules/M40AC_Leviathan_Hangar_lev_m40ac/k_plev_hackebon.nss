#include "k_inc_utility"

void main() {
	RemovePartyMember(0);
	RemoveAvailableNPC(0);
	SetGlobalNumber("K_KOTOR_MASTER", 20);
	SetGlobalNumber("K_CAPTURED_LEV", 10);
	StartNewModule("ebo_m40ad", "", "", "", "", "", "", "");
}
