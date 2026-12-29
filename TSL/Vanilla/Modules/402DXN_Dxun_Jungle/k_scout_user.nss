#include "k_inc_hawk"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
								int nGlobal = GetGlobalNumber("402DXN_Scouts_Dead");
								SetGlobalNumber("402DXN_Scouts_Dead", (nGlobal + 1));
								if (nGlobal == 5) {
									object oWp_scoutdie3 = GetWaypointByTag("wp_scoutdie1");
									CreateObject(1, "npc_2scout002", GetLocation(oWp_scoutdie3), 0);
									oWp_scoutdie3 = GetWaypointByTag("wp_scoutdie2");
									CreateObject(1, "npc_2scout002", GetLocation(oWp_scoutdie3), 0);
									oWp_scoutdie3 = GetWaypointByTag("wp_scoutdie3");
									CreateObject(1, "npc_2scout002", GetLocation(oWp_scoutdie3), 0);
									AddJournalQuestEntry("scouthunt", 40, 0);
								}
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
										}
										else {
											if (int1 == 1011) {
											}
											else {
												if (int1 == HOSTILE_RETREAT) {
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
