#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
						}
						else {
							if ((nUser == 1007)) {
								int nGlobal = GetGlobalNumber("402DXN_Scouts_Dead");
								SetGlobalNumber("402DXN_Scouts_Dead", (nGlobal + 1));
								if ((nGlobal == 5)) {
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
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
										else {
											if ((nUser == 1011)) {
											}
											else {
												if ((nUser == HOSTILE_RETREAT)) {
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
