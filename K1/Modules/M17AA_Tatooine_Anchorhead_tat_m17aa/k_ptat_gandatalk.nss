#include "k_inc_tat"

 void main() {
 	object oEntering = GetEnteringObject();
 	object oPC = GetFirstPC();
 	object oTat17_gandaspawn = GetWaypointByTag("tat17_gandaspawn");
 	location location1 = GetLocation(oTat17_gandaspawn);
 	if ((GetIsPC(oEntering) && (GetRaceCompleteGlobal() == 3))) {
 		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
 		SetPartyLeader(0xFFFFFFFF);
 		object oTat17_xracer_01 = CreateObject(1, "tat17_xracer_01", location1, 0);
 		AssignCommand(oTat17_xracer_01, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", ""));
 		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
 	}
 }
