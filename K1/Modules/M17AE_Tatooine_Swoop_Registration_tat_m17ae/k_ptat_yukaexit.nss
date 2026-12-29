// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 void main() {
 	object oTat17_yukaexit = GetWaypointByTag("tat17_yukaexit");
 	SetGlobalFadeOut(0.0, 2.0, 0.0, 0.0, 0.0);
 	ActionPauseConversation();
 	ActionMoveToObject(oTat17_yukaexit, 0, 1.0);
 	ActionResumeConversation();
 }
