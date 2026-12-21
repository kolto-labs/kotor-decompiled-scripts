#include "k_inc_tat"

void main() {
	object oEntering = GetEnteringObject();
	object oPC = GetFirstPC();
	object oTat18_11komad_01 = GetObjectByTag("tat18_11komad_01", 0);
	if ((GetTag(oEntering) == "tat18_bantha")) {
		AssignCommand(oEntering, ClearAllActions());
		if ((GetBanthaLuredLocal() == 0)) {
			SetBanthaLuredLocal(1);
			SetKomadReadyLocal(1);
			AssignCommand(oTat18_11komad_01, ActionStartConversation(oTat18_11komad_01, "", 0, 0, 1, "", "", "", "", "", ""));
		}
	}
}
