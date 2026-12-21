#include "k_inc_tat"

void main() {
	object oEntering = GetEnteringObject();
	object oPC = GetFirstPC();
	object oTat18_11komad_01 = GetObjectByTag("tat18_11komad_01", 0);
	object oTat18_bantha = GetObjectByTag("tat18_bantha", 0);
	object object9 = GetObjectByTag("tat18_bantha", 1);
	object object11 = GetObjectByTag("tat18_bantha", 2);
	object oTat18_wp_bantha1 = GetWaypointByTag("tat18_wp_bantha1");
	object oTat18_wp_bantha2 = GetWaypointByTag("tat18_wp_bantha2");
	object oTat18_wp_bantha3 = GetWaypointByTag("tat18_wp_bantha3");
	if ((GetTag(oEntering) == "tat18_bantha")) {
		if ((GetBanthaLuredLocal() == 0)) {
			SetBanthaLuredLocal(1);
			SetKomadReadyLocal(1);
			AssignCommand(oTat18_bantha, ClearAllActions());
			AssignCommand(object9, ClearAllActions());
			AssignCommand(object11, ClearAllActions());
			AssignCommand(oTat18_bantha, ActionMoveToObject(oTat18_wp_bantha1, 0, 1.0));
			AssignCommand(object9, ActionMoveToObject(oTat18_wp_bantha2, 0, 1.0));
			AssignCommand(object11, ActionMoveToObject(oTat18_wp_bantha3, 0, 1.0));
			if ((GetIsObjectValid(oTat18_11komad_01) == 1)) {
				AssignCommand(oTat18_11komad_01, ActionStartConversation(oTat18_11komad_01, "", 0, 0, 1, "", "", "", "", "", ""));
			}
			else {
				ExecuteScript("k_ptat_spwnkrayt", OBJECT_SELF, 0xFFFFFFFF);
			}
			DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
		}
	}
}
