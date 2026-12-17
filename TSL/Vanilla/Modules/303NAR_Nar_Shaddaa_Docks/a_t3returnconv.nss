#include "k_inc_utility"

void main() {
	if ((!GetIsPC(GetEnteringObject()))) {
		return;
	}
	if ((GetGlobalNumber("303NAR_Got_Codes") != 1)) {
		return;
	}
	if ((!GetLocalBoolean(OBJECT_SELF, 31))) {
	}
	object oAtton = GetObjectByTag("Atton", 0);
	if (GetIsObjectValid(oAtton)) {
		SetLocalBoolean(OBJECT_SELF, 31, 1);
		object oMira = GetObjectByTag("Mira", 0);
		DelayCommand(2.5, AssignCommand(oMira, ActionStartConversation(GetFirstPC(), "miraapt", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
}
