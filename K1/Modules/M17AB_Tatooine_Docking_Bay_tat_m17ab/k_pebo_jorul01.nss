#include "k_inc_utility"

void main() {
	object oTat17ab_exit = GetWaypointByTag("tat17ab_exit");
	SetGlobalNumber("EBO_GIZKA_PLOT", 1);
	SetGlobalFadeOut(0.0, 3.0, 0.0, 0.0, 0.0);
	ActionPauseConversation();
	ActionForceMoveToObject(oTat17ab_exit, 1, 1.0, 30.0);
	ActionResumeConversation();
}
