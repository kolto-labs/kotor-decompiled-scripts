#include "k_inc_glob_party"

void main() {
	if (GetLoadFromSaveGame()) {
		return;
	}
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		if ((!GetGlobalBoolean("202_FIRST_ENTER"))) {
			SetGlobalBoolean("202_FIRST_ENTER", 1);
			ClearPlayerParty();
			SpawnAllAvailablePartyMembers();
			ExecuteScript("my_clear_inv", GetFirstPC(), 0xFFFFFFFF);
		}
	}
}
