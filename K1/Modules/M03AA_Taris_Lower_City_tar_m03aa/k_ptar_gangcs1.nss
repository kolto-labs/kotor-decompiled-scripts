#include "k_inc_utility"
#include "k_inc_fakecombat"

void main() {
	int nUnused;
	object oBek = GetObjectByTag("tar03_bekcs0", 0);
	object oVulkar = GetObjectByTag("tar03_vulkcut0", 0);
	FAI_PerformFakeTalent(oVulkar, oBek, TalentFeat(28), 1);
	DelayCommand(1.0, FAI_PerformFakeAttack(oBek, oVulkar, 0));
	DelayCommand(1.0, FAI_PerformFakeAttack(GetObjectByTag("tar03_bekcs1", 0), GetObjectByTag("tar03_vulkcut1", 0), 0));
	DelayCommand(1.0, FAI_PerformFakeAttack(GetObjectByTag("tar03_vulkcut2", 0), GetObjectByTag("tar03_bekcs2", 0), 0));
	ActionPauseConversation();
	ExecuteScript("k_ptar_foo", OBJECT_SELF, 0xFFFFFFFF);
	ExecuteScript("k_act_cmusic_on", OBJECT_SELF, 0xFFFFFFFF);
}
