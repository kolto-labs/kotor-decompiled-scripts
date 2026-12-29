#include "k_inc_tat"

 void main() {
 	object oPC = GetFirstPC();
 	object oKas18_ambush_spk = GetObjectByTag("kas18_ambush_spk", 0);
 	SetDockingPaidLocal(1, OBJECT_SELF);
 	CancelCombat(oPC);
 	AssignCommand(oKas18_ambush_spk, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", ""));
 }
