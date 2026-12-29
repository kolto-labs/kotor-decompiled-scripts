#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oG_T_TRAP002 = GetObjectByTag("G_T_TRAP002", 0);
	if (GetIsObjectValid(oG_T_TRAP002)) {
		DestroyObject(oG_T_TRAP002, 0.0, 1, 0.0);
	}
	object oKor39_kor36 = GetObjectByTag("kor39_kor36", 0);
	SetLocked(oKor39_kor36, 0);
	object oKor39_dooracid = GetObjectByTag("kor39_dooracid", 0);
	SetLocked(oKor39_dooracid, 0);
	object oK39_door_starmap = GetObjectByTag("k39_door_starmap", 0);
	SetLocked(oK39_door_starmap, 0);
	object oSpeaker = GetPCSpeaker();
	object oK39_way_yuthexit = GetObjectByTag("k39_way_yuthexit", 0);
	UT_LightHigh(oSpeaker);
	SetGlobalNumber("KOR_FINAL_TEST", 7);
	if (GetIsObjectValid(oK39_way_yuthexit)) {
		ActionMoveToObject(oK39_way_yuthexit, 0, 1.0);
		Db_PostString("Waypoint valid", 6, 6, 5.0);
	}
	else {
		Db_PostString("Waypoint not valid", 6, 6, 5.0);
	}
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	SetCommandable(0, OBJECT_SELF);
}
