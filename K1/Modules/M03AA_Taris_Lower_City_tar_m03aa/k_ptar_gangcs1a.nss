#include "k_inc_utility"
#include "k_inc_fakecombat"

void main() {
	int nUnused;
	object oBek = GetObjectByTag("tar03_bekcs1", 0);
	object oVulkar = GetObjectByTag("tar03_vulkcut1", 0);
	object oSecondVulkar = GetObjectByTag("tar03_vulkcut0", 0);
	FAI_PerformFakeAttack(oVulkar, oBek, 0);
	DelayCommand(3.0, FAI_PerformFakeTalent(oSecondVulkar, oBek, TalentFeat(28), 1));
	ActionPauseConversation();
	ExecuteScript("k_ptar_foo", OBJECT_SELF, 0xFFFFFFFF);
}
