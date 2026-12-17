#include "k_inc_utility"

void main() {
	if ((((((GetEnteringObject() == GetFirstPC()) && (GetGlobalBoolean("K_STAR_MAP_TATOOINE") == 1)) && (GetGlobalNumber("K_Genoharadan") == 0)) && (GetGlobalNumber("K_Kalo_Bandon") >= 20)) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		CreateObject(1, "k_senni_vek", GetLocation(GetObjectByTag("wp_sennispawn1", 0)), 0);
		NoClicksFor(1.2);
		DelayCommand(1.0, AssignCommand(GetObjectByTag("SenniVek", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "")));
	}
}
