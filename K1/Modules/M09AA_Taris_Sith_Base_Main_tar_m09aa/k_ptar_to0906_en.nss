#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	Db_PostString("GOING DOWN...", 5, 5, 5.0);
	AssignCommand(GetPartyMemberByIndex(0), ActionJumpToObject(GetObjectByTag("tar09_sw09aa06", 0), 0));
	if ((GetPartyMemberCount() > 1)) {
		Db_PostString("MOVING NPC 1", 5, 5, 5.0);
		AssignCommand(GetPartyMemberByIndex(1), ClearAllActions());
		AssignCommand(GetPartyMemberByIndex(1), ActionJumpToObject(GetObjectByTag("tar09_sw09aa06a", 0), 0));
	}
	if ((GetPartyMemberCount() > 2)) {
		Db_PostString("MOVING NPC 2", 5, 6, 5.0);
		AssignCommand(GetPartyMemberByIndex(2), ClearAllActions());
		AssignCommand(GetPartyMemberByIndex(2), ActionJumpToObject(GetObjectByTag("tar09_sw09aa06b", 0), 0));
	}
}
