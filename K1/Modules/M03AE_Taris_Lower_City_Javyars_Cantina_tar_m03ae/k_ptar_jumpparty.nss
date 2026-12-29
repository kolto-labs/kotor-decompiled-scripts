#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oNPC = GetPartyMemberByIndex(1);
	AssignCommand(oNPC, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
	UT_TeleportPartyMember(oNPC, GetLocation(GetObjectByTag("tar03_wppartya", 0)));
	oNPC = GetPartyMemberByIndex(2);
	AssignCommand(oNPC, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
	UT_TeleportPartyMember(oNPC, GetLocation(GetObjectByTag("tar03_wppartyb", 0)));
}
