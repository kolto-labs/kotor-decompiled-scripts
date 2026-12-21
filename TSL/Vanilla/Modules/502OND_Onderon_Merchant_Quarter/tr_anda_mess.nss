#include "k_inc_fab"

void main() {
	object oEntering = GetEnteringObject();
	if ((!GetIsPartyLeader(oEntering))) {
		return;
	}
	if ((GetGlobalNumber("502OND_Vocal_Vaklu") != 1)) {
		return;
	}
	if ((GetGlobalNumber("512OND_Visited") == 0)) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 40)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 40, 1);
	if ((GetJournalEntry("matter_leader") != 0)) {
		return;
	}
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	SetGlobalFadeIn(0.5, 1.5, 0.0, 0.0, 0.0);
	AssignCommand(GetFirstPC(), ClearAllActions());
	object object4 = FAB_Spawn("anda_mess", 0);
	DelayCommand(0.2, AssignCommand(object4, ActionStartConversation(oEntering, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}
