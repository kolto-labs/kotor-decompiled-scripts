#include "k_inc_kas"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oPartyMember = GetPartyMemberByIndex(1);
	object object5 = GetPartyMemberByIndex(2);
	AssignCommand(oNPC, ClearAllActions());
	AssignCommand(oPartyMember, ClearAllActions());
	AssignCommand(object5, ClearAllActions());
	ClearAllActions();
	SetFreyyrBeatLocal(1);
	ChangeToStandardFaction(OBJECT_SELF, 5);
	SignalEvent(OBJECT_SELF, EventUserDefined(100));
}
