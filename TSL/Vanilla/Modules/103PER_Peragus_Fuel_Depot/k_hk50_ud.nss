#include "k_inc_generic"
#include "k_inc_utility"

void ReturnHome(string sWaypoint) {
	object oHK50 = OBJECT_SELF;
	if (GetCommandable(oHK50)) {
		ClearAllActions();
		CancelCombat(oHK50);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, oHK50));
		SetCommandable(0, OBJECT_SELF);
	}
}

void main() {
	int nUserEvent = GetUserDefinedEventNumber();
	if ((nUserEvent == 1001)) {
	}
	else {
		if ((nUserEvent == 1002)) {
			object oPerceived = GetLastPerceived();
			if (((GetIsPC(oPerceived) && GetLastPerceptionSeen()) && GetLocalBoolean(OBJECT_SELF, 57))) {
				ClearAllActions();
				ActionWait(2.0);
				ActionBarkString(50675);
			}
		}
		else {
			if ((nUserEvent == 1003)) {
			}
			else {
				if ((nUserEvent == 1004)) {
				}
				else {
					if ((nUserEvent == 1005)) {
					}
					else {
						if ((nUserEvent == 1006)) {
						}
						else {
							if ((nUserEvent == 1007)) {
							}
							else {
								if ((nUserEvent == 1008)) {
								}
								else {
									if ((nUserEvent == 1009)) {
									}
									else {
										if ((nUserEvent == 1010)) {
										}
										else {
											if ((nUserEvent == 1011)) {
												AurPostString("k_hk50_ud: let's walk around", 5, 5, 5.0);
												GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, 1);
												GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_START_AT_NEAREST, 1);
												GN_SetWalkWayPointsSeries(1);
												GN_WalkWayPoints();
											}
											else {
												if ((nUserEvent == HOSTILE_RETREAT)) {
													ReturnHome("wp_homebase");
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
