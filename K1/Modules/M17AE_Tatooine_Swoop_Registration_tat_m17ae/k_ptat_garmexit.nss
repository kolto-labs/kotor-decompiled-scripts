// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 void main() {
 	object oTat17_garmexit = GetWaypointByTag("tat17_garmexit");
 	SetGlobalFadeOut(0.0, 2.0, 0.0, 0.0, 0.0);
 	ActionPauseConversation();
 	ActionMoveToObject(oTat17_garmexit, 0, 1.0);
 	ActionResumeConversation();
 }
