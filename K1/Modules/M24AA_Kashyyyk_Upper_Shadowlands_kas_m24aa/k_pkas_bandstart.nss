#include "k_inc_utility"

void main() {
	object oKas_pcjump0_wp = GetObjectByTag("kas_pcjump0_wp", 0);
	object oKas_pcjump1_wp = GetObjectByTag("kas_pcjump1_wp", 0);
	object oKas_pcjump2_wp = GetObjectByTag("kas_pcjump2_wp", 0);
	object oKas_bandon = GetObjectByTag("kas_bandon", 0);
	object oKas_bandon_thug1 = GetObjectByTag("kas_bandon_thug1", 0);
	object oKas_bandon_thug2 = GetObjectByTag("kas_bandon_thug2", 0);
	UT_ActionPauseConversation(6.6);
	SetPartyLeader(0xFFFFFFFF);
	DelayCommand(0.6, UT_TeleportWholeParty(oKas_pcjump0_wp, oKas_pcjump1_wp, oKas_pcjump2_wp));
	DelayCommand(4.7, AssignCommand(oKas_bandon_thug1, SetFacingPoint(GetPosition(GetFirstPC()))));
	DelayCommand(4.8500004, AssignCommand(oKas_bandon_thug2, SetFacingPoint(GetPosition(GetFirstPC()))));
	DelayCommand(5.0, AssignCommand(oKas_bandon, SetFacingPoint(GetPosition(GetFirstPC()))));
	DelayCommand(5.2, SetDialogPlaceableCamera(20));
}
