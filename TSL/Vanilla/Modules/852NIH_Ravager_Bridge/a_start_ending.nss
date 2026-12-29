#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oBridge = GetObjectByTag("Bridge", 0);
	AssignCommand(oBridge, ActionOpenDoor(oBridge));
	SetLocked(oBridge, 1);
	SetGlobalNumber("852NIH_Nihilus_Dead", 1);
	object oVisasMarr = GetObjectByTag("VisasMarr", 0);
	object oMand = GetObjectByTag("Mand", 0);
	object oPC = GetFirstPC();
	if ((GetGlobalNumber("852NIH_VisasSacrifice") == 1)) {
		SetGlobalNumber("000_Visas_Dead", 1);
		AurPostString("Nihilus Is Dead - Visas Sacrifice", 5, 5, 5.0);
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		AssignCommand(oVisasMarr, ClearAllActions());
		AssignCommand(oVisasMarr, ClearAllEffects());
		AssignCommand(oMand, ClearAllActions());
		AssignCommand(oMand, ClearAllEffects());
		AssignCommand(oVisasMarr, ActionStartConversation(GetFirstPC(), "852sacri", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		UT_RestorePartyToOneHealth();
	}
	else {
		AurPostString("Nihilus Is Dead", 5, 5, 5.0);
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		AssignCommand(oVisasMarr, ClearAllActions());
		AssignCommand(oVisasMarr, ClearAllEffects());
		AssignCommand(oMand, ClearAllActions());
		AssignCommand(oMand, ClearAllEffects());
		AssignCommand(oVisasMarr, ActionStartConversation(GetFirstPC(), "852end", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		UT_RestorePartyToOneHealth();
	}
}
