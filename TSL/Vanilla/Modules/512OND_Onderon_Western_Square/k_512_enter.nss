#include "k_inc_generic"
#include "k_inc_fab"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering != GetFirstPC())) {
		return;
	}
	if (GetLoadFromSaveGame()) {
		return;
	}
	object oTo_502 = GetObjectByTag("To_502", 0);
	object oFrom_503OND;
	object oNpc_dhagon;
	int int2;
	if ((!GetLocalBoolean(oTo_502, 42))) {
		SetLocalBoolean(oTo_502, 42, 1);
		oNpc_dhagon = GetObjectByTag("th_lead", 0);
		SetGlobalNumber("512OND_Visited", 1);
		AssignCommand(oNpc_dhagon, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		return;
	}
	if (((GetGlobalNumber("502OND_Dhagon_Free") == 1) && (!GetLocalBoolean(oTo_502, 40)))) {
		oNpc_dhagon = CreateObject(1, "npc_dhagon", GetLocation(GetWaypointByTag("wp_dhagon")), 0);
		SetLocalBoolean(oTo_502, 40, 1);
		AssignCommand(oNpc_dhagon, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		return;
	}
	if (((GetGlobalNumber("502OND_End_First") == 2) && (!GetLocalBoolean(oTo_502, 41)))) {
		DestroyObject(GetObjectByTag("g_riiken", 0), 0.0, 0, 0.0, 0);
		object oDhagon_door = GetObjectByTag("dhagon_door", 0);
		ActionLockObject(oDhagon_door);
		ActionCloseDoor(oDhagon_door);
		DestroyObject(GetObjectByTag("dhagon", 0), 0.0, 0, 0.0, 0);
		SetLocalBoolean(oTo_502, 41, 1);
		oFrom_503OND = GetObjectByTag("From_503OND", 0);
		int2 = 1;
		while ((int2 <= 4)) {
			oNpc_dhagon = FAB_Spawn("vaklu_troop", 1);
			DelayCommand(((-8.0) + (IntToFloat(int2) * 8)), AssignCommand(oNpc_dhagon, ActionForceMoveToObject(oFrom_503OND, 1, 1.0, 30.0)));
			oNpc_dhagon = FAB_Spawn("vaklu_troop", 2);
			DelayCommand(((-7.5) + (IntToFloat(int2) * 8)), AssignCommand(oNpc_dhagon, ActionForceMoveToObject(oFrom_503OND, 1, 1.0, 30.0)));
			(int2++);
		}
		FAB_Spawn("vaklu_troop", 1);
		FAB_Spawn("vaklu_troop", 2);
		FAB_Spawn("vaklu_troop", 3);
	}
	object oTr_bh1_talk = GetObjectByTag("tr_bh1_talk", 0);
	if ((GetLocalBoolean(oTr_bh1_talk, 40) && (!GetLocalBoolean(OBJECT_SELF, 46)))) {
		int int10;
		DestroyObject(GetObjectByTag("bhunter1", 0), 0.0, 0, 0.0, 0);
		int10 = 8;
		while ((int10 >= 0)) {
			DestroyObject(GetObjectByTag("bh_thug1", int10), 0.0, 0, 0.0, 0);
			DestroyObject(GetObjectByTag("bh_thug2", int10), 0.0, 0, 0.0, 0);
			(int10--);
		}
		SetLocalBoolean(OBJECT_SELF, 46, 1);
	}
}
