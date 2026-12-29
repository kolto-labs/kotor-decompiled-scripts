#include "k_inc_utility"

void main() {
	object oSittingSelkath = GetObjectByTag("SittingSelkath", 0);
	object object3 = GetObjectByTag("SittingSelkath", 1);
	object oSittingRodian = GetObjectByTag("SittingRodian", 0);
	object object7 = GetObjectByTag("SittingRodian", 1);
	object oBp_calo_ambush = GetObjectByTag("bp_calo_ambush", 0);
	location location1 = GetLocation(GetObjectByTag("ambush_jump_thug1", 0));
	location location3 = GetLocation(GetObjectByTag("ambush_jump_thug3", 0));
	location location5 = GetLocation(GetObjectByTag("ambush_jump_thug2", 0));
	location location7 = GetLocation(GetObjectByTag("ambush_jump_thug4", 0));
	location location9 = GetLocation(GetObjectByTag("ambush_jump_calo", 0));
	object object16 = GetItemPossessedBy(oBp_calo_ambush, "G_W_HVYBLSTR01");
	UT_ActionPauseConversation(4.8);
	DestroyObject(oSittingSelkath, 0.0, 0, 0.0);
	DestroyObject(object3, 0.0, 0, 0.0);
	DestroyObject(oSittingRodian, 0.0, 0, 0.0);
	DestroyObject(object7, 0.0, 0, 0.0);
	DestroyObject(oBp_calo_ambush, 0.0, 0, 0.0);
	CreateObject(1, "bp_calo_ambush1", location1, 0);
	DelayCommand(0.1, UT_CreateObject(1, "bp_calo_ambush2", location5));
	DelayCommand(0.2, UT_CreateObject(1, "bp_calo_ambush4", location3));
	DelayCommand(0.3, UT_CreateObject(1, "bp_calo_ambush3", location7));
	DelayCommand(0.4, UT_CreateObject(1, "bp_calo_ambush_2", location9));
}
