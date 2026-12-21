#include "k_inc_unk_combat_guard"

void UNK_SetRedRakataHostile() {
	object oAreaObject;
	SetGlobalNumber("Unk_redvill", 99);
	SetGlobalBoolean("Unk_RedHostile", TRUE);
	oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while (GetIsObjectValid(oAreaObject)) {
		ChangeToStandardFaction(oAreaObject, STANDARD_FACTION_HOSTILE_1);
		AssignCommand(oAreaObject, ClearAllActions());
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
}

void main() {
	UNK_SetRedRakataHostile();
	CreateObject(1, "g_rakatan01", GetLocation(GetObjectByTag("rakspawn3", 0)), 0);
	CreateObject(1, "g_rakatan01", GetLocation(GetObjectByTag("rakspawn3", 0)), 0);
	CreateObject(1, "g_rakatan02", GetLocation(GetObjectByTag("rakspawn3", 0)), 0);
	GN_DetermineCombatRound(OBJECT_INVALID);
}
