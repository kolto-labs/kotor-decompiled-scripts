#include "k_inc_generic"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (GetGlobalBoolean("KOR_END_HOSTILE")) {
			DestroyObject(OBJECT_SELF, 0.0, 1, 0.0);
		}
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
								object oKor35_sithduel = GetObjectByTag("kor35_sithduel", 0);
								object oK35_way_duel = GetObjectByTag("k35_way_duel", 0);
								CancelCombat(oKor35_sithduel);
								AssignCommand(oKor35_sithduel, ActionMoveToObject(oK35_way_duel, 0, 1.0));
								ChangeToStandardFaction(oKor35_sithduel, 5);
								object oKor35_duelconv = GetObjectByTag("kor35_duelconv", 0);
								AssignCommand(oKor35_duelconv, ActionResumeConversation());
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
