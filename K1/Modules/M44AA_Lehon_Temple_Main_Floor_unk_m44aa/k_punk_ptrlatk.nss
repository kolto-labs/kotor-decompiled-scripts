#include "k_inc_gen_leh"
#include "k_inc_util_old"

void sub5();

void sub5() {
	if (!GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE)) {
		string string1 = "POST_";
		string string2 = "WP_";
		string string3;
		int nLocal = GetLocalNumber(OBJECT_SELF, WALKWAYS_CURRENT_POSITION);
		int nLocal2 = GetLocalNumber(OBJECT_SELF, WALKWAYS_END_POINT);
		int nLocal3 = GetLocalNumber(OBJECT_SELF, WALKWAYS_SERIES_NUMBER);
		if ((nLocal < 10) && (nLocal > 0)) {
			string3 = ("0" + IntToString(nLocal));
		}
		else {
			if (nLocal == 0) {
				if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM)) {
					nLocal = (Random(nLocal2) + 1);
					if (nLocal < 10) {
						string3 = ("0" + IntToString(nLocal));
					}
					else {
						string3 = IntToString(nLocal);
					}
				}
				else {
					string3 = "01";
				}
			}
			else {
				if (nLocal < 10) {
					string3 = ("0" + IntToString(nLocal));
				}
				else {
					string3 = IntToString(nLocal);
				}
			}
		}
		string string9;
		string string10;
		if (nLocal3 > 0) {
			string string11;
			if (nLocal3 < 10) {
				string11 = ("0" + IntToString(nLocal3));
			}
			else {
				string11 = IntToString(nLocal3);
			}
			string10 = ((string2 + string11) + "_02");
		}
		else {
			string10 = ((string2 + GetTag(OBJECT_SELF)) + "_02");
		}
		object oWP = GetWaypointByTag(string10);
		if ((nLocal2 == 0) && GetIsObjectValid(oWP)) {
		}
		if (GetIsObjectValid(oWP)) {
			int nLen = GetStringLength(string10);
			string9 = (GetStringLeft(string10, (nLen - 2)) + string3);
		}
		else {
			string2 = "UNKNOWN";
			string9 = (string1 + GetTag(OBJECT_SELF));
		}
		PrintString(("GENERIC DEBUG *************** Move to Post Marked as " + string9));
		object object3 = GetWaypointByTag(string9);
		int int14 = GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RUN);
		if (GetDistanceToObject2D(object3) <= 2.5) {
			int int16;
			if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM)) {
				nLocal = (Random(nLocal2) + 1);
			}
			else {
				if ((nLocal < nLocal2) && (!GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM))) {
					int16 = GN_GetWayPointDirection(nLocal2, nLocal);
					nLocal = (nLocal + int16);
				}
				else {
					if (nLocal == nLocal2) {
						int16 = GN_GetWayPointDirection(nLocal2, nLocal);
						if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_ONCE)) {
							GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, 1);
						}
						else {
							if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR)) {
								nLocal = 1;
								GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DIRECTION, 0);
							}
							else {
								nLocal = (nLocal + int16);
							}
						}
					}
				}
			}
		}
		if (GetIsObjectValid(GetWaypointByTag(string9))) {
			ClearAllActions();
			object3 = GetWaypointByTag(string9);
			float float2 = (GetDistanceBetween2D(GetWaypointByTag(string9), OBJECT_SELF) / 1.5);
			if (float2 < 30.0) {
				float2 = 30.0;
			}
			ActionForceMoveToObject(object3, GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RUN), 2.5, 200.0);
			SetLocalNumber(OBJECT_SELF, WALKWAYS_CURRENT_POSITION, nLocal);
			int nRandom;
			if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP)) {
				nRandom = d3(1);
				ActionWait(IntToFloat(nRandom));
			}
			else {
				if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_LONG)) {
					nRandom = (d6(1) + 6);
					ActionWait(IntToFloat(nRandom));
				}
				else {
					if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_RANDOM)) {
						nRandom = d12(1);
						ActionWait(IntToFloat(nRandom));
					}
				}
			}
			if (string2 != "UNKNOWN") {
				ActionDoCommand(sub5());
			}
		}
	}
}

void main() {
	ChangeToStandardFaction(OBJECT_SELF, 2);
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR, 1);
	GN_SetWalkWayPointsSeries(2);
	GN_SetListeningPatterns();
	sub5();
}
