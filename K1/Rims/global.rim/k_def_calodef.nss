#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
			if (GetLastPerceptionSeen()) {
				if ((GetLastPerceived() == GetPartyMemberByIndex(0))) {
					Db_PostString("Player is Seen", 5, 5, 4.0);
					ClearAllActions();
					if (((GetTag(OBJECT_SELF) == "CaloNord") && (GetGlobalNumber("K_KALO_BANDON") >= 10))) {
						Db_PostString("Talking To Play", 5, 6, 4.0);
						GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_PERCEPTION, 0);
						ActionStartConversation(GetPartyMemberByIndex(0), "k_h_calo", 0, 0, 1, "", "", "", "", "", "");
					}
					else {
						if (((GetTag(OBJECT_SELF) == "g_bandon") && (GetGlobalNumber("K_KALO_BANDON") >= 30))) {
							GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_PERCEPTION, 0);
							ActionStartConversation(GetPartyMemberByIndex(0), "k_h_bandon", 0, 0, 1, "", "", "", "", "", "");
						}
					}
				}
			}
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
