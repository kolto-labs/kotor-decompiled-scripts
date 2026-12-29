#include "k_inc_tat"

 void main() {
 	object oNearestTat_exit = GetNearestObjectByTag("tat_exit", OBJECT_SELF, 1);
 	SetGlobalFadeOut(0.0, 3.0, 0.0, 0.0, 0.0);
 	ActionPauseConversation();
 	ActionMoveToObject(oNearestTat_exit, 1, 1.0);
 	ActionResumeConversation();
 }
