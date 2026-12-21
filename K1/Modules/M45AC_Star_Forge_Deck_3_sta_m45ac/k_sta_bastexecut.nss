#include "k_inc_generic_v1"
#include "k_inc_debug"

void main() {
	object oPC = GetFirstPC();
	object oK45_door_bast1 = GetObjectByTag("k45_door_bast1", 0);
	object oK45_door_bast2 = GetObjectByTag("k45_door_bast2", 0);
	SetLocked(oK45_door_bast2, 0);
	SetMinOneHP(OBJECT_SELF, 0);
	ChangeToStandardFaction(OBJECT_SELF, 1);
	ActionDoCommand(GN_DetermineCombatRound(oPC));
	int nGlobal = GetGlobalNumber("Sta_BastConversion");
	Db_PostString(("Bast Conversion = " + IntToString(nGlobal)), 10, 10, 4.0);
}
