#include "k_inc_glob_party"

void main() {
	if (GetLoadFromSaveGame()) {
		return;
	}
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		SetFadeUntilScript();
		SetNPCSelectability(1, 1);
		SetNPCSelectability(0, 1);
		SetNPCSelectability(6, 1);
		SetNPCSelectability(8, 1);
		ClearPlayerParty();
		SpawnAllAvailablePartyMembers();
		if ((GetGender(oEntering) == 0)) {
			CreateObject(1, "p_handmaiden", GetLocation(GetObjectByTag("WP_gspawn_handmaiden", 0)), 0);
		}
		object oAtton = GetObjectByTag("Atton", 0);
		AssignCommand(oAtton, ClearAllActions());
		AssignCommand(oEntering, ClearAllActions());
		AurPostString("ABOUT TO START HOLOREC", 5, 18, 10.0);
		DelayCommand(1.0, AssignCommand(oAtton, ActionStartConversation(oEntering, "holorec", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
}
