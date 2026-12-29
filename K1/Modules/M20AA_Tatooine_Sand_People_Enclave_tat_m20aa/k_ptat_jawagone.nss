#include "k_inc_tat"

 void main() {
 	object oTat20_06jawa_02 = GetObjectByTag("tat20_06jawa_02", 0);
 	object oTarget = GetObjectByTag("tat20_06jawa_02", 1);
 	object oTarget2 = GetObjectByTag("tat20_06jawa_02", 2);
 	ClearAllActions();
 	SetJawaCaptiveGlobal(3);
 	SetIzizCaptiveGlobal(3);
 	DestroyObject(oTat20_06jawa_02, 0.0, 1, 0.0);
 	DestroyObject(oTarget, 0.0, 1, 0.0);
 	DestroyObject(oTarget2, 0.0, 1, 0.0);
 	SetGlobalFadeIn(0.0, 2.0, 0.0, 0.0, 0.0);
 	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 1, 0.0));
 }
