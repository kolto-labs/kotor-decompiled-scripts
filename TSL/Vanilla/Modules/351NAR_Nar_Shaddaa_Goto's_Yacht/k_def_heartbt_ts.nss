#include "k_inc_switch"

void main() {
	if (((GetObjectSeen(GetPartyLeader(), OBJECT_SELF) && (GetStandardFaction(OBJECT_SELF) != 1)) && (!GetLocalBoolean(OBJECT_SELF, 45)))) {
		SetLocalBoolean(OBJECT_SELF, 45, 1);
		AssignCommand(OBJECT_SELF, ClearAllActions());
		DelayCommand(0.1, AssignCommand(OBJECT_SELF, ActionStartConversation(GetPartyLeader(), "twinsun1", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_HEARTBEAT);
}
