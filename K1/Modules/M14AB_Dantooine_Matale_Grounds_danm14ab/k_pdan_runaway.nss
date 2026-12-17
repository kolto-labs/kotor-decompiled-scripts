#include "k_inc_utility"

void main() {
	UT_ActionPauseConversation(2.8);
	object oNPC = GetPartyMemberByIndex(0);
	object oPartyMember = GetPartyMemberByIndex(1);
	object object5 = GetPartyMemberByIndex(2);
	object oDan_party_move0 = GetObjectByTag("dan_party_move0", 0);
	object oDan_party_move1 = GetObjectByTag("dan_party_move1", 0);
	object oDan_party_move2 = GetObjectByTag("dan_party_move2", 0);
	location lLocation = GetLocation(GetObjectByTag("dan_spawn_zuulan", 0));
	location location3 = GetLocation(GetObjectByTag("dan_spawn_droid1", 0));
	location location5 = GetLocation(GetObjectByTag("dan_spawn_droid2", 0));
	SetLockHeadFollowInDialog(oNPC, 1);
	DelayCommand(3.8, SetLockHeadFollowInDialog(oNPC, 0));
	AssignCommand(object5, ActionMoveToObject(oDan_party_move2, 1, 1.0));
	AssignCommand(oPartyMember, ActionMoveToObject(oDan_party_move1, 1, 1.0));
	DelayCommand(0.1, AssignCommand(oNPC, ActionMoveToObject(oDan_party_move0, 1, 1.0)));
	CreateObject(1, "dan_cut_zuulan", lLocation, 0);
	CreateObject(1, "dan_cut_droid1", location3, 0);
	CreateObject(1, "dan_cut_droid2", location5, 0);
}
