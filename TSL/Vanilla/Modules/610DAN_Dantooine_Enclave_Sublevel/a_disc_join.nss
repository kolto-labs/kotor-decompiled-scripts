#include "k_inc_glob_party"

void main() {
	object oDisciple = GetObjectByTag("Disciple", 0);
	if (GetIsObjectValid(oDisciple)) {
		ChangeToStandardFaction(oDisciple, 2);
		ClearPlayerParty();
		AddAvailableNPCByObject(11, oDisciple);
		SetGlobalNumber("000_Disciple_Joined", 1);
		AddPartyMember(11, oDisciple);
		ShowPartySelectionGUI("", 0xFFFFFFFF, 0xFFFFFFFF, 0);
	}
	else {
		AurPostString("ERROR: Disciple not valid.", 5, 15, 10.0);
	}
}
