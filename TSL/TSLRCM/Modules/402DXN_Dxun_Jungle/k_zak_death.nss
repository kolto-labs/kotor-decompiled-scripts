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
							object oNpc_davrel = GetObjectByTag("npc_davrel", 0);
							if (GetStandardFaction(oNpc_davrel) == 5) {
								ChangeToStandardFaction(oNpc_davrel, 2);
								AssignCommand(oNpc_davrel, ActionMoveToObject(GetObjectByTag("wp_dav_zakk", 0), 1, 1.0));
							}
						}
						else {
							if (int1 == 1007) {
								int nGlobal = GetGlobalNumber("402DXN_Davrel_Fate");
								object oTarget = GetObjectByTag("npc_davrel", 0);
								AddJournalQuestEntry("zchallenge", 20, 0);
								AurPostString(("402DXN_Davrel_Fate = " + IntToString(nGlobal)), 5, 5, 5.0);
								SetGlobalNumber("403DXN_Zakkeg_Ch", 2);
								if ((nGlobal == 3) && (!GetIsObjectValid(oTarget))) {
									AddJournalQuestEntry("zchallenge", 30, 0);
									SetGlobalNumber("402DXN_Davrel_Fate", 5);
									AurPostString(("Davrel is detecting as dead," + IntToString(nGlobal)), 5, 5, 5.0);
								}
								if ((nGlobal == 3) && GetIsObjectValid(oTarget)) {
									AurPostString(("Davrel is detecting as alive, " + IntToString(nGlobal)), 5, 5, 5.0);
									AddJournalQuestEntry("zchallenge", 30, 0);
									SetGlobalNumber("402DXN_Davrel_Fate", 4);
									NoClicksFor(3.2);
									SetLocalBoolean(oTarget, 48, 1);
									DelayCommand(2.0, AssignCommand(oTarget, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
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
