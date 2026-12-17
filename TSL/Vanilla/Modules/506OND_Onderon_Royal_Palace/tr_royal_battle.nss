#include "k_inc_revive"

void main() {
	object oEntering = GetEnteringObject();
	if ((!GetIsPartyLeader(oEntering))) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 40)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 40, 1);
	if ((!GetIsXBox())) {
		RevivePartyMembers();
		SetPartyLeader(0xFFFFFFFF);
	}
	DelayCommand(0.1, AssignCommand(GetObjectByTag("invis_vaklu", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}
