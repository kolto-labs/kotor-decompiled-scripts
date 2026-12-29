#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
	}
	else {
		if ((int1 == 1002)) {
			object oPerceived = GetLastPerceived();
			if (((GetIsPC(oPerceived) && GetLastPerceptionSeen()) && GetLocalBoolean(OBJECT_SELF, 57))) {
				ClearAllActions();
				ActionWait(2.0);
				ActionBarkString(50675);
			}
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
						}
						else {
							if ((int1 == 1007)) {
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
										}
										else {
											if ((int1 == 1011)) {
												AurPostString("k_hk50_ud: let's walk around", 5, 5, 5.0);
												GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_WALK_RANDOM, 1);
												GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_START_AT_NEAREST, 1);
												GN_SetWalkWayPointsSeries(1);
												GN_WalkWayPoints();
											}
											else {
												if ((int1 == HOSTILE_RETREAT)) {
													UT_ReturnToBase("wp_homebase");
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
