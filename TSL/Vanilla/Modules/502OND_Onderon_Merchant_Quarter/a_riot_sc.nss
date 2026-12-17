#include "k_inc_ai_old"

void sub104(object objectParam1) {
	AssignCommand(objectParam1, GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, 1));
	AssignCommand(objectParam1, GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_RANDOM, 1));
	AssignCommand(objectParam1, GN_SetWalkWayPointsSeries(2));
	AssignCommand(objectParam1, GN_SetUpWayPoints());
	AssignCommand(objectParam1, GN_WalkWayPoints());
}

void sub103(int intParam1) {
	int int1;
	object oNpc_ond_soldi001;
	int1 = 0;
	while ((int1 < 6)) {
		{
			string string1;
			string string2;
			string1 = ("sp_riot_guard" + IntToString((int1 + 1)));
			string2 = ("wp_riot_guard" + IntToString((int1 + 1)));
			oNpc_ond_soldi001 = CreateObject(1, "npc_ond_soldi001", GetLocation(GetObjectByTag(string1, 0)), 0);
			AssignCommand(oNpc_ond_soldi001, ActionMoveToObject(GetObjectByTag(string2, 0), 1, 1.0));
			if (intParam1) {
				AssignCommand(oNpc_ond_soldi001, ActionDoCommand(ChangeToStandardFaction(oNpc_ond_soldi001, 1)));
			}
			else {
				AssignCommand(oNpc_ond_soldi001, ActionDoCommand(ChangeToStandardFaction(oNpc_ond_soldi001, 2)));
			}
		}
		(int1++);
	}
}

void sub1(object objectParam1, int intParam2) {
	ChangeToStandardFaction(objectParam1, intParam2);
	AssignCommand(objectParam1, GN_OldDetermineCombatRound(OBJECT_INVALID));
}

void main() {
	int nParam1 = GetScriptParameter(1);
	int int3;
	object oMp_crowd;
	switch (nParam1) {
		case 1:
			int3 = 0;
			while ((int3 <= 8)) {
				oMp_crowd = GetObjectByTag("mp_crowd_vaklu", int3);
				SetLocalBoolean(oMp_crowd, 40, 0);
				if (GetIsObjectValid(oMp_crowd)) {
					sub1(oMp_crowd, 1);
				}
				(int3++);
			}
			int3 = 0;
			while ((int3 <= 8)) {
				oMp_crowd = GetObjectByTag("mp_crowd", int3);
				SetLocalBoolean(oMp_crowd, 40, 0);
				if (GetIsObjectValid(oMp_crowd)) {
					sub1(oMp_crowd, 2);
				}
				(int3++);
			}
			sub1(GetObjectByTag("ponlar", 0), 1);
			sub1(GetObjectByTag("mp_psoldier", 0), 2);
			DelayCommand(15.0, sub103(0));
			break;
		case 2:
			int3 = 0;
			while ((int3 <= 8)) {
				oMp_crowd = GetObjectByTag("mp_crowd_vaklu", int3);
				SetLocalBoolean(oMp_crowd, 40, 0);
				if (GetIsObjectValid(oMp_crowd)) {
					sub1(oMp_crowd, 4);
				}
				(int3++);
			}
			int3 = 0;
			while ((int3 <= 8)) {
				oMp_crowd = GetObjectByTag("mp_crowd", int3);
				SetLocalBoolean(oMp_crowd, 40, 0);
				if (GetIsObjectValid(oMp_crowd)) {
					sub1(oMp_crowd, 2);
				}
				(int3++);
			}
			sub1(GetObjectByTag("ponlar", 0), 4);
			sub1(GetObjectByTag("mp_psoldier", 0), 2);
			DelayCommand(15.0, sub103(0));
			break;
		case 3:
			SetLocalBoolean(GetObjectByTag("wp_ponlar", 0), 41, 1);
			int3 = 0;
			while ((int3 <= 8)) {
				oMp_crowd = GetObjectByTag("mp_crowd_vaklu", int3);
				SetLocalBoolean(oMp_crowd, 40, 0);
				if (GetIsObjectValid(oMp_crowd)) {
					sub1(oMp_crowd, 2);
				}
				(int3++);
			}
			int3 = 0;
			while ((int3 <= 8)) {
				oMp_crowd = GetObjectByTag("mp_crowd", int3);
				SetLocalBoolean(oMp_crowd, 40, 0);
				if (GetIsObjectValid(oMp_crowd)) {
					sub1(oMp_crowd, 1);
				}
				(int3++);
			}
			sub1(GetObjectByTag("ponlar", 0), 2);
			sub1(GetObjectByTag("mp_psoldier", 0), 1);
			DelayCommand(15.0, sub103(1));
			break;
		case 4:
			int3 = 0;
			while ((int3 <= 8)) {
				oMp_crowd = GetObjectByTag("mp_crowd_vaklu", int3);
				if (GetIsObjectValid(oMp_crowd)) {
					SetLocalBoolean(oMp_crowd, 40, 0);
					DelayCommand(IntToFloat(Random(20)), sub104(oMp_crowd));
				}
				(int3++);
			}
			int3 = 0;
			while ((int3 <= 8)) {
				oMp_crowd = GetObjectByTag("mp_crowd", int3);
				if (GetIsObjectValid(oMp_crowd)) {
					SetLocalBoolean(oMp_crowd, 40, 0);
					DelayCommand(IntToFloat(Random(20)), sub104(oMp_crowd));
				}
				(int3++);
			}
			break;
		case 5:
			{
				int nParam2 = GetScriptParameter(2);
				SetLocalBoolean(OBJECT_SELF, nParam2, 0);
				object object17;
				int3 = 0;
				while ((int3 < 3)) {
				{
					string string1;
					oMp_crowd = GetObjectByTag("mp_crowd_vaklu", int3);
					string1 = (("wp_mobv" + IntToString((int3 + 1))) + "_spawn");
					AssignCommand(oMp_crowd, GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, 0));
					AssignCommand(oMp_crowd, GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_RANDOM, 0));
					AssignCommand(oMp_crowd, ClearAllActions());
					AssignCommand(oMp_crowd, ActionJumpToObject(GetObjectByTag(string1, 0), 1));
					string1 = (("wp_mobv" + IntToString((int3 + 1))) + "_walk");
					AssignCommand(oMp_crowd, ActionMoveToObject(GetObjectByTag(string1, 0), 0, 1.0));
					SetLocalBoolean(oMp_crowd, 40, 1);
				}
					(int3++);
				}
				int3 = 0;
				while ((int3 < 4)) {
				{
					string string4;
					oMp_crowd = GetObjectByTag("mp_crowd", int3);
					string4 = (("wp_mob" + IntToString((int3 + 1))) + "_spawn");
					AssignCommand(oMp_crowd, GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, 0));
					AssignCommand(oMp_crowd, GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_RANDOM, 0));
					AssignCommand(oMp_crowd, ClearAllActions());
					AssignCommand(oMp_crowd, ActionJumpToObject(GetObjectByTag(string4, 0), 1));
					string4 = (("wp_mob" + IntToString((int3 + 1))) + "_walk");
					AssignCommand(oMp_crowd, ActionMoveToObject(GetObjectByTag(string4, 0), 0, 1.0));
					SetLocalBoolean(oMp_crowd, 40, 1);
				}
					(int3++);
				}
			}
			break;
	}
}
