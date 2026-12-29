#include "k_inc_tat"

 void main() {
 	SetGriffGreetaGlobal(1);
 	if ((IsNPCPartyMember(6) == 0)) {
 		object oMission = GetObjectByTag("Mission", 0);
 		DestroyObject(oMission, 0.0, 1, 0.0);
 	}
 	DestroyObject(OBJECT_SELF, 0.0, 1, 0.0);
 }
