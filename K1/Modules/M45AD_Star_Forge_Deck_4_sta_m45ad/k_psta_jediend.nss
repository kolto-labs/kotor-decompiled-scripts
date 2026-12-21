#include "k_inc_sta_captive"

void main() {

	object oMalak = GetObjectByTag("sta_45darthMalak", 0);
	object oPC = GetFirstPC();

	SetPlotFlag(OBJECT_SELF, FALSE);

	AssignCommand(oMalak, ClearAllActions());

	ChangeToStandardFaction(oMalak, STANDARD_FACTION_HOSTILE_1);

	AssignCommand(oMalak, DelayCommand(0.5, GN_DetermineCombatRound(oPC)));

	DestroyObject(GetNearestObjectByTag("sta_malak_drain", OBJECT_SELF, 1), 0.0, FALSE, 0.0);
	DestroyObject(GetNearestObjectByTag("sta_malak_trig", OBJECT_SELF, 1), 0.0, FALSE, 0.0);

	SetGlobalBoolean("STA_MALAK_DRAIN", FALSE);

	AssignCommand(GetArea(OBJECT_SELF), DelayCommand(0.3, CaptiveFaction(STANDARD_FACTION_HOSTILE_1)));

	AssignCommand(OBJECT_SELF, DelayCommand(0.1, DestroyObject(OBJECT_SELF)));
}
