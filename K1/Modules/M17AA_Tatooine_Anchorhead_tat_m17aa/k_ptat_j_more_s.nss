#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	SetIzizPaidMoreLocal(1);
	ActionPauseConversation();
	GiveGoldToCreature(oPC, 500);
	ActionResumeConversation();
}
