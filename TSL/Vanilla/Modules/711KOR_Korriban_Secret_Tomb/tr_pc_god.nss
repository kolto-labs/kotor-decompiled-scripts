#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	if (GetLocalBoolean(OBJECT_SELF, 57)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 57, 1);
	if ((!IsDarkHigh())) {
		SetMinOneHP(oPC, 1);
	}
	SetGlobalNumber("711KOR_Vision_Track", 3);
	AurPostString(("Vision Track - " + IntToString(GetGlobalNumber("711KOR_Vision_Track"))), 5, 5, 2.0);
	DelayCommand(1.0, AssignCommand(GetObjectByTag("g_repsold_capt", 0), ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}
