#include "k_inc_utility"

void main() {
	if ((GetEnteringObject() != GetFirstPC())) {
		return;
	}
	if ((GetGlobalNumber("305NAR_Visquis_Attack") == 0)) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 34)) {
		return;
	}
	AurPostString("a_post305", 20, 20, 5.0);
	object object3;
	string string1;
	if ((GetGlobalNumber("303NAR_Hanharr_Side") == 1)) {
		object oWp_kreia_whend = GetWaypointByTag("wp_kreia_whend");
		AurPostString("a_post305: hanharr", 20, 21, 5.0);
		CreateObject(1, "p_Hanharr", GetLocation(GetObjectByTag("WP_MIRA_MIRA_APT_0", 0)), 0);
		string1 = "hanapt";
		SpawnAvailableNPC(6, GetLocation(oWp_kreia_whend));
	}
	else {
		AurPostString("a_post305: mira", 20, 22, 5.0);
		SpawnAvailableNPC(7, GetLocation(GetObjectByTag("WP_MIRA_MIRA_APT_0", 0)));
		string1 = "miraapt";
	}
	object oInvisoKreia = GetObjectByTag("InvisoKreia", 0);
	if (GetIsObjectValid(oInvisoKreia)) {
		SetLocalBoolean(OBJECT_SELF, 34, 1);
		AurPostString(("Conversation " + string1), 20, 23, 5.0);
		AssignCommand(oInvisoKreia, ClearAllActions());
		DelayCommand(1.0, AssignCommand(oInvisoKreia, ActionStartConversation(GetPartyLeader(), string1, 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
}
