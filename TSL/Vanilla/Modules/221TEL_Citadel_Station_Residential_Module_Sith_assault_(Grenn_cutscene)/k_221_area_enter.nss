#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetFirstPC() == oEntering)) {
		if ((!GetGlobalBoolean("221_FIRST_ENTER"))) {
			SetGlobalBoolean("221_FIRST_ENTER", 1);
			SetNPCSelectability(4, 1);
			SetNPCSelectability(2, 0);
			SetPlayerParty(0, (-1));
			object object4 = SpawnIndividualPartyMember(2, "wp_mandalore_sp");
		}
	}
}
