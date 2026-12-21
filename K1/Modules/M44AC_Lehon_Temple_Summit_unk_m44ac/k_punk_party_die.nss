#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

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
							if ((GetGlobalBoolean("UNK_PARTY_DOWN") == 1)) {
								CancelCombat(GetPartyMemberByIndex(0));
								CancelCombat(GetPartyMemberByIndex(1));
								AssignCommand(GetPartyMemberByIndex(0), ClearAllActions());
								AssignCommand(GetPartyMemberByIndex(1), ClearAllActions());
								Db_PostString("start conv", 5, 5, 1.0);
								AssignCommand(GetObjectByTag("Bastila", 0), DelayCommand(1.0, ActionStartConversation(GetPartyMemberByIndex(0), "", 0, 0, 0, "", "", "", "", "", "")));
							}
							else {
								SetGlobalBoolean("UNK_PARTY_DOWN", 1);
								Db_PostString("one down", 5, 5, 1.0);
							}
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
