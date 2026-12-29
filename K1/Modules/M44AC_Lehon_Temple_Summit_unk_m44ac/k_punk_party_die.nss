#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
	}
	else {
		if ((int1 == 1002)) {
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
