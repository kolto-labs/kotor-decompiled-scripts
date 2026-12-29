// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 void main() {
 	object oTat17_zoriisexit = GetWaypointByTag("tat17_zoriisexit");
 	SetGlobalFadeOut(0.0, 3.0, 0.0, 0.0, 0.0);
 	ActionPauseConversation();
 	ActionMoveToObject(oTat17_zoriisexit, 0, 1.0);
 	ActionResumeConversation();
 }
