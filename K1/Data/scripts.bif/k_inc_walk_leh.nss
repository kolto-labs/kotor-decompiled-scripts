#include "k_inc_gen_leh"

void GN_WalkWayPoints();

void GN_WalkWayPoints()
{
	if ((!GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE))) {
		string sPost = "POST_";
		string sWays = "WP_";
		string sWayNumber;
		int nCurrentTarget = GetLocalNumber(OBJECT_SELF, WALKWAYS_CURRENT_POSITION);
		int nEndArray = GetLocalNumber(OBJECT_SELF, WALKWAYS_END_POINT);
		int nSeriesInt = GetLocalNumber(OBJECT_SELF, WALKWAYS_SERIES_NUMBER);
		if (((nCurrentTarget < 10) && (nCurrentTarget > 0))) {
			sWayNumber = ("0" + IntToString(nCurrentTarget));
		}
		else {
			if ((nCurrentTarget == 0)) {
				if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM)) {
					nCurrentTarget = (Random(nEndArray) + 1);
					if ((nCurrentTarget < 10)) {
						sWayNumber = ("0" + IntToString(nCurrentTarget));
					}
					else {
						sWayNumber = IntToString(nCurrentTarget);
					}
				}
				else {
					sWayNumber = "01";
				}
			}
			else {
				if ((nCurrentTarget < 10)) {
					sWayNumber = ("0" + IntToString(nCurrentTarget));
				}
				else {
					sWayNumber = IntToString(nCurrentTarget);
				}
			}
		}
		string sMoveWay;
		string sTestWay;
		if ((nSeriesInt > 0)) {
			string sSeriesWay;
			if ((nSeriesInt < 10)) {
				sSeriesWay = ("0" + IntToString(nSeriesInt));
			}
			else {
				sSeriesWay = IntToString(nSeriesInt);
			}
			sTestWay = ((sWays + sSeriesWay) + "_02");
		}
		else {
			sTestWay = ((sWays + GetTag(OBJECT_SELF)) + "_02");
		}
		object oTestWay = GetWaypointByTag(sTestWay);
		if (((nEndArray == 0) && GetIsObjectValid(oTestWay))) {
		}
		if (GetIsObjectValid(oTestWay)) {
			int nLength = GetStringLength(sTestWay);
			sMoveWay = (GetStringLeft(sTestWay, (nLength - 2)) + sWayNumber);
		}
		else {
			sWays = "UNKNOWN";
			sMoveWay = (sPost + GetTag(OBJECT_SELF));
		}
		PrintString(("GENERIC DEBUG *************** Move to Post Marked as " + sMoveWay));
		object oWay = GetWaypointByTag(sMoveWay);
		int nRun = GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RUN);
		if ((GetDistanceToObject2D(oWay) <= 2.5)) {
			int nDirection;
			if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM)) {
				nCurrentTarget = (Random(nEndArray) + 1);
			}
			else {
				if (((nCurrentTarget < nEndArray) && (!GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM)))) {
					nDirection = GN_GetWayPointDirection(nEndArray, nCurrentTarget);
					nCurrentTarget = (nCurrentTarget + nDirection);
				}
				else {
					if ((nCurrentTarget == nEndArray)) {
						nDirection = GN_GetWayPointDirection(nEndArray, nCurrentTarget);
						if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_ONCE)) {
							GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, 1);
						}
						else {
							if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_CIRCULAR)) {
								nCurrentTarget = 1;
								GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DIRECTION, 0);
							}
							else {
								nCurrentTarget = (nCurrentTarget + nDirection);
							}
						}
					}
				}
			}
		}
		if (GetIsObjectValid(GetWaypointByTag(sMoveWay))) {
			ClearAllActions();
			oWay = GetWaypointByTag(sMoveWay);
			float fTimeOut = (GetDistanceBetween2D(GetWaypointByTag(sMoveWay), OBJECT_SELF) / 1.5);
			if ((fTimeOut < 30.0)) {
				fTimeOut = 30.0;
			}
			ActionForceMoveToObject(oWay, GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RUN), 2.5, 200.0);
			SetLocalNumber(OBJECT_SELF, WALKWAYS_CURRENT_POSITION, nCurrentTarget);
			int nRand;
			if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP)) {
				nRand = d3(1);
				ActionWait(IntToFloat(nRand));
			}
			else {
				if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_LONG)) {
					nRand = (d6(1) + 6);
					ActionWait(IntToFloat(nRand));
				}
				else {
					if (GN_GetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_STOP_RANDOM)) {
						nRand = d12(1);
						ActionWait(IntToFloat(nRand));
					}
				}
			}
			if ((sWays != "UNKNOWN")) {
				ActionDoCommand(GN_WalkWayPoints());
			}
		}
	}
}
