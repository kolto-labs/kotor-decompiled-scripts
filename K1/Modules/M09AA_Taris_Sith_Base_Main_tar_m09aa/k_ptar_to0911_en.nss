#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	Db_PostString("GOING UP...", 5, 5, 5.0);
	AssignCommand(GetPartyMemberByIndex(0), ActionJumpToObject(GetObjectByTag("tar09_sw09aa11", 0), 0));
	if (((GetPartyMemberCount() > 1) && GetIsObjectValid(GetObjectByTag("tar09_sw09aa11a", 0)))) {
		Db_PostString("MOVING NPC 1", 5, 5, 5.0);
		AssignCommand(GetPartyMemberByIndex(1), ClearAllActions());
		AssignCommand(GetPartyMemberByIndex(1), ActionJumpToObject(GetObjectByTag("tar09_sw09aa11a", 0), 0));
	}
	if (((GetPartyMemberCount() > 2) && GetIsObjectValid(GetObjectByTag("tar09_sw09aa11b", 0)))) {
		Db_PostString("MOVING NPC 2", 5, 6, 5.0);
		AssignCommand(GetPartyMemberByIndex(2), ClearAllActions());
		AssignCommand(GetPartyMemberByIndex(2), ActionJumpToObject(GetObjectByTag("tar09_sw09aa11b", 0), 0));
	}
}
