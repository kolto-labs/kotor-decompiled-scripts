#include "k_inc_glob_party"

void main() {
	SetPartyLeader(0xFFFFFFFF);
	object oNPC = GetPartyMemberByIndex(1);
	object object3 = GetPartyMemberByIndex(2);
	if (GetIsObjectValid(oNPC)) {
		RemovePartyMember(GetNPCConstant(GetTag(oNPC)));
		DestroyObject(oNPC, 0.0, 0, 0.0, 0);
	}
	if (GetIsObjectValid(object3)) {
		RemovePartyMember(GetNPCConstant(GetTag(object3)));
		DestroyObject(object3, 0.0, 0, 0.0, 0);
	}
	object oWP_KREIA_0 = GetWaypointByTag("WP_ATTON_0");
	object object7 = SpawnAvailableNPC(0, GetLocation(oWP_KREIA_0));
	oWP_KREIA_0 = GetWaypointByTag("WP_KREIA_0");
	object object10 = SpawnAvailableNPC(6, GetLocation(oWP_KREIA_0));
	AddPartyMember(0, object7);
	AddPartyMember(6, object10);
	AssignCommand(object7, ActionPlayAnimation(26, 1.0, (-1.0)));
	AssignCommand(object10, ActionPlayAnimation(26, 1.0, (-1.0)));
}
