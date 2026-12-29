#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oCalo032 = GetObjectByTag("calo032", 0);
	object oBP_EXIT2_WP = GetObjectByTag("BP_EXIT2_WP", 0);
	object oNPC = GetPartyMemberByIndex(0);
	ActionPauseConversation();
	AssignCommand(oCalo032, UT_PlotMoveLocation(GetLocation(oBP_EXIT2_WP), 0));
	DelayCommand(1.6, AssignCommand(GetNearestObjectByTag("ptar_stnddr", OBJECT_SELF, 1), ActionOpenDoor(OBJECT_SELF)));
	DelayCommand(3.5, ActionResumeConversation());
}
