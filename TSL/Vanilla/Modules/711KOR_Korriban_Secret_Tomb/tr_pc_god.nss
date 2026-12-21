#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 0) && (nAlign < 20))) {
		return 1;
	}
	else {
		return 0;
	}
}

void main() {
	object oPC = GetFirstPC();
	if (GetLocalBoolean(OBJECT_SELF, 57)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 57, 1);
	if ((!sub1())) {
		SetMinOneHP(oPC, 1);
	}
	SetGlobalNumber("711KOR_Vision_Track", 3);
	AurPostString(("Vision Track - " + IntToString(GetGlobalNumber("711KOR_Vision_Track"))), 5, 5, 2.0);
	DelayCommand(1.0, AssignCommand(GetObjectByTag("g_repsold_capt", 0), ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}
