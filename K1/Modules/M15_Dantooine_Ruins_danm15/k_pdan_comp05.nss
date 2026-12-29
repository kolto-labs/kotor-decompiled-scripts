#include "k_inc_dan"

 void main() {
 	object object1 = GetBastila();
 	object oPC = GetFirstPC();
 	object oMan15_door03 = GetObjectByTag("man15_door03", 0);
 	SetLocked(oMan15_door03, 0);
 	AssignCommand(oMan15_door03, ActionOpenDoor(oMan15_door03));
 	DelayCommand(2.0, AssignCommand(object1, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "")));
 }
