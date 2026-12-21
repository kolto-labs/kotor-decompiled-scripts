#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	UT_LightMed(oPC);
	CreateItemOnObject("G_I_DRDUTLDEV004", oPC, 1);
	CreateItemOnObject("G_I_DRDUTLDEV007", oPC, 1);
	CreateItemOnObject("G_I_DRDUTLDEV009", oPC, 1);
	CreateItemOnObject("G_I_DRDHVPLAT003", oPC, 1);
	SetGlobalNumber("KOR_ROGUE_DROID", 1);
	object oK38a_door_locked = GetObjectByTag("k38a_door_locked", 0);
	SetLocked(oK38a_door_locked, 0);
	object oK38a_assassindrd = GetObjectByTag("k38a_assassindrd", 0);
	object oK38a_way_exit = GetObjectByTag("k38a_way_exit", 0);
	ActionOpenDoor(oK38a_door_locked);
	ActionMoveToObject(oK38a_way_exit, 1, 1.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	SetCommandable(0, OBJECT_SELF);
}
