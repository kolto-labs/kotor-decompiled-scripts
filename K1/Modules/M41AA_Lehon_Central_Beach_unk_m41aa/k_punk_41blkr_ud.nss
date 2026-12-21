#include "k_inc_gen_leh"
#include "k_inc_util_leh"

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
							}
							else {
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
											object oAreaObject;
											Db_PostString("TESTING SPELL...", 5, 5, 1.0);
											if ((UT_IsDarkSidePower(GetLastSpell()) && (!GetGlobalBoolean("UNK_USEDDARKSIDE")))) {
												SetGlobalBoolean("UNK_USEDDARKSIDE", 1);
												oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
												while (GetIsObjectValid(oAreaObject)) {
													if ((GetTag(oAreaObject) == "blackrakata411")) {
														AssignCommand(oAreaObject, SurrenderToEnemies());
														ChangeToStandardFaction(oAreaObject, STANDARD_FACTION_NEUTRAL);
													}
													oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
												}
												AssignCommand(GetNearestObjectByTag("blackrakata411", OBJECT_SELF, 1), ActionStartConversation(GetFirstPC(), "", FALSE, CONVERSATION_TYPE_CINEMATIC, FALSE));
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
