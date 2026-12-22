#include "k_inc_utility"

object oRulan = GetObjectByTag("Rulan");
object oGlobalPC = GetFirstPC();
object oGlobalPM1 = GetPartyMemberByIndex(1);
object oGlobalPM2 = GetPartyMemberByIndex(2);

void main() {
	object oPartyJump0 = GetObjectByTag("kas_rulan_party0_jump");
	object oPartyJump1 = GetObjectByTag("kas_rulan_party1_jump");
	object oPartyJump2 = GetObjectByTag("kas_rulan_party2_jump");
	UT_ActionPauseConversation(2.8);
	SetPartyLeader(0xFFFFFFFF);
	DelayCommand(0.1, UT_TeleportWholeParty(oPartyJump0, oPartyJump1, oPartyJump2));
	DelayCommand(0.5, AssignCommand(oRulan, SetFacingPoint(GetPosition(oGlobalPC))));
}
