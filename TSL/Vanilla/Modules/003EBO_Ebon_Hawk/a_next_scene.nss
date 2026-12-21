#include "k_inc_ebo_cut"

void main() {
	SetGlobalFadeOut();
	SetFadeUntilScript();

	object oPC = GetFirstPC();
	object oWP = GetObjectByTag("WP_from_outside");
	int nParam = GetScriptParameter(1);

	switch (nParam) {
		case 0:
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(oPC, ActionJumpToLocation(GetLocation(oWP)));
			AssignCommand(oPC, TriggerCutscenes());
			break;
		case 1:
			if (GetGlobalBoolean("003EBO_CLEANUP_VISAS")) {
				SetGlobalBoolean("003EBO_CLEANUP_VISAS", FALSE);
				SpawnIndividualPartyMember(NPC_VISAS, "WP_gspawn_");

			}
			ResetEbonHawk();
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(oPC, RunCutscene(0));
			break;
	}
}
