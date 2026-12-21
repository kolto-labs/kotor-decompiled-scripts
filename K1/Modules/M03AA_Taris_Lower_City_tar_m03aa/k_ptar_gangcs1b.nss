#include "k_inc_utility"
#include "k_inc_fakecombat"

void main() {
	int nUnused;
	object oBek = GetObjectByTag("tar03_bekcs2", 0);
	object oVulkar = GetObjectByTag("tar03_vulkcut2", 0);
	FAI_PerformFakeAttack(oBek, oVulkar, 0);
	DelayCommand(3.0, FAI_PerformFakeTalent(oVulkar, oBek, TalentFeat(28), 1));
	ActionPauseConversation();
	ExecuteScript("k_ptar_foo", OBJECT_SELF, 0xFFFFFFFF);
}
