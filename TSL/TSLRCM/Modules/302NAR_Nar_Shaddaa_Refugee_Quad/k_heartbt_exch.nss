#include "k_inc_switch"

void main() {
	if ((((GetGlobalNumber("302_AngryExchangeThug") > 0) && GetObjectSeen(GetPartyMemberByIndex(0), OBJECT_SELF)) && (GetStandardFaction(OBJECT_SELF) != 1))) {
		ChangeToStandardFaction(OBJECT_SELF, 1);
		IncrementGlobalNumber("302_AngryExchangeThug", 1);
		AssignCommand(OBJECT_SELF, ClearAllActions());
		DelayCommand(0.1, AssignCommand(OBJECT_SELF, ActionAttack(GetPartyLeader(), 0)));
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_HEARTBEAT);
}
