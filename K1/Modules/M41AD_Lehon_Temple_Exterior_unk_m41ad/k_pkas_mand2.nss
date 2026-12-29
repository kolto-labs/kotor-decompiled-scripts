#include "k_inc_util_old"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oNearestBp_facing = GetNearestObjectByTag("bp_facing", OBJECT_SELF, 1);
}
