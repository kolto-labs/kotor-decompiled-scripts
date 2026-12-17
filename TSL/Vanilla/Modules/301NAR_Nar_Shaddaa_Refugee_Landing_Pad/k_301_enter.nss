#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		if ((!GetGlobalBoolean("301_FIRST_ENTER"))) {
			SetGlobalBoolean("301_FIRST_ENTER", 1);
			ClearPlayerParty();
			SpawnIndividualPartyMember(0, "WP_gspawn_");
			SpawnIndividualPartyMember(6, "WP_gspawn_");
			if ((GetNPCSelectability(9) != (-1))) {
				SpawnIndividualPartyMember(9, "WP_gspawn_");
			}
			if ((GetNPCSelectability(11) != (-1))) {
				SpawnIndividualPartyMember(11, "WP_gspawn_");
			}
			if ((GetNPCSelectability(4) != (-1))) {
				SpawnIndividualPartyMember(4, "WP_gspawn_");
			}
		}
		if (GetLocalBoolean(OBJECT_SELF, 30)) {
			return;
		}
		SetLocalBoolean(OBJECT_SELF, 30, 1);
		object oAtton = GetObjectByTag("atton", 0);
		if (GetIsObjectValid(oAtton)) {
			AssignCommand(GetFirstPC(), ClearAllActions());
			AssignCommand(oAtton, ClearAllActions());
			AssignCommand(oAtton, ActionStartConversation(GetFirstPC(), "Arrival", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
		else {
			AurPostString("ERROR: Atton not available!", 5, 16, 10.0);
			return;
		}
	}
}
