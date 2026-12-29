#include "k_inc_tat"

 void main() {
 	object oTat20_06jawa_02 = GetObjectByTag("tat20_06jawa_02", 0);
 	object object3 = GetObjectByTag("tat20_06jawa_02", 1);
 	object object5 = GetObjectByTag("tat20_06jawa_02", 2);
 	ClearAllActions();
 	SetJawaCaptiveGlobal(3);
 	SetIzizCaptiveGlobal(3);
 	DestroyObject(oTat20_06jawa_02, 0.0, 1, 0.0);
 	DestroyObject(object3, 0.0, 1, 0.0);
 	DestroyObject(object5, 0.0, 1, 0.0);
 	SetGlobalFadeIn(0.0, 2.0, 0.0, 0.0, 0.0);
 	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 1, 0.0));
 }
