#include "k_inc_tat"

 void main() {
 	object oTat20aa_exit = GetWaypointByTag("tat20aa_exit");
 	ClearAllActions();
 	SetGriffGreetaGlobal(1);
 	SetMissionCaptiveGlobal(3);
 	SetGriffCaptiveGlobal(3);
 	ActionMoveToObject(oTat20aa_exit, 1, 1.0);
 	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 1, 0.0));
 	SetCommandable(0, OBJECT_SELF);
 }
