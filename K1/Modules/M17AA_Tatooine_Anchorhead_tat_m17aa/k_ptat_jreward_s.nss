#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetItemPossessedBy(OBJECT_SELF, "G_I_FRARMBNDS04");
	SetIzizRewardedLocal(1);
	ActionPauseConversation();
	CreateItemOnObject("G_I_FRARMBNDS04", GetFirstPC(), 1);
	ActionResumeConversation();
}
