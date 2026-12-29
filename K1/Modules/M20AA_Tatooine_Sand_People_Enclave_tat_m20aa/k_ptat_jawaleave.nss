#include "k_inc_tat"

 void main() {
 	object oTat20_jawaexit = GetWaypointByTag("tat20_jawaexit");
 	object oTat20_06jawa_02 = GetObjectByTag("tat20_06jawa_02", 0);
 	object oTarget = GetObjectByTag("tat20_06jawa_02", 1);
 	object oTarget2 = GetObjectByTag("tat20_06jawa_02", 2);
 	ClearAllActions();
 	SetJawaCaptiveGlobal(3);
 	SetIzizCaptiveGlobal(3);
 	SetGlobalFadeOut(0.0, 2.0, 0.0, 0.0, 0.0);
 	AssignCommand(oTat20_06jawa_02, ClearAllActions());
 	AssignCommand(oTat20_06jawa_02, ActionMoveToObject(oTat20_jawaexit, 1, 1.0));
 	AssignCommand(oTarget, ClearAllActions());
 	AssignCommand(oTarget, ActionMoveToObject(oTat20_jawaexit, 1, 1.0));
 	AssignCommand(oTarget2, ClearAllActions());
 	AssignCommand(oTarget2, ActionMoveToObject(oTat20_jawaexit, 1, 1.0));
 	ActionPauseConversation();
 	ActionMoveToObject(oTat20_jawaexit, 1, 1.0);
 	ActionResumeConversation();
 }
