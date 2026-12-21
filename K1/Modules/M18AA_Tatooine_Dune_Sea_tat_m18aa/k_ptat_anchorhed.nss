#include "k_inc_tat"
#include "k_inc_tat_disguise"

void main() {
	object oEntering = GetEnteringObject();
	object oPC = GetFirstPC();
	object oTat18_tuskanfac = GetObjectByTag("tat18_tuskanfac", 0);
	if ((GetIsPC(oEntering) == 1)) {
		if ((GetGlobalBoolean("tat_TuskenSuit") == 1)) {
			AdjustReputation(oPC, oTat18_tuskanfac, (-50));
			SetGlobalBoolean("tat_TuskenSuit", 0);
		}
		RemoveSandpeopleDisguiseEarly();
	}
}
