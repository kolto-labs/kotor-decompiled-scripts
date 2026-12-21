#include "k_inc_generic"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (GetGlobalBoolean("KOR_END_HOSTILE")) {
			DestroyObject(OBJECT_SELF, 0.0, 1, 0.0);
		}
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
								object oKor35_sithduel = GetObjectByTag("kor35_sithduel", 0);
								object oK35_way_duel = GetObjectByTag("k35_way_duel", 0);
								CancelCombat(oKor35_sithduel);
								AssignCommand(oKor35_sithduel, ActionMoveToObject(oK35_way_duel, 0, 1.0));
								ChangeToStandardFaction(oKor35_sithduel, 5);
								object oKor35_duelconv = GetObjectByTag("kor35_duelconv", 0);
								AssignCommand(oKor35_duelconv, ActionResumeConversation());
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
