#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetPartyLeader())) {
		object oTr_mandalorians = GetObjectByTag("tr_mandalorians", 0);
		if (GetIsObjectValid(oTr_mandalorians)) {
			if ((!GetLocalBoolean(oTr_mandalorians, 29))) {
				SetLocalBoolean(oTr_mandalorians, 29, 1);
				CreateObject(1, "222_kelborn", GetLocation(GetObjectByTag("wp_kelborn_sp", 0)), 0);
				CreateObject(1, "222_zuka", GetLocation(GetObjectByTag("wp_zuka_sp", 0)), 0);
				SpawnIndividualPartyMember(2, "WP_gspawn_");
				object oMand = GetObjectByTag("mand", 0);
				DelayCommand(0.1, AssignCommand(oMand, ClearAllActions()));
				DelayCommand(0.1, AssignCommand(oMand, ActionStartConversation(GetFirstPC(), "222mand", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
			}
		}
	}
}
