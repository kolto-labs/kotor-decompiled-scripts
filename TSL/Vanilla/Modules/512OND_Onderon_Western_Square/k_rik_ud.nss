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
								if ((GetJournalEntry("matter_leader") >= 10)) {
									AddJournalQuestEntry("matter_leader", (GetJournalEntry("matter_leader") + 10), 0);
								}
								SetGlobalNumber("502OND_Captain_Killer", (GetGlobalNumber("502OND_Captain_Killer") + 1));
								if (GetLocalBoolean(OBJECT_SELF, 40)) {
									SetGlobalNumber("512OND_Riiken_Patrol", 2);
								}
								else {
									object oNearestThug_beast = GetNearestObjectByTag("thug_beast", OBJECT_SELF, 1);
									AssignCommand(oNearestThug_beast, ActionForceMoveToObject(GetFirstPC(), 1, 5.0, 30.0));
									DelayCommand(1.0, AssignCommand(oNearestThug_beast, ActionStartConversation(GetFirstPC(), "ri_end", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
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
