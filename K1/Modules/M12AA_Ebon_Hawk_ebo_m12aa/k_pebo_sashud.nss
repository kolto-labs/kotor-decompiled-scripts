#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 666)) {
		if (((GetGlobalNumber("Ebo_sasha_State") >= 20) && (GetGlobalNumber("Ebo_sasha_State") < 40))) {
			ClearAllActions();
			NoClicksFor(0.4);
			DelayCommand(0.2, ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0));
		}
	}
	else {
		if ((nUser == 667)) {
			if ((GetIsConversationActive() == 0)) {
				ActionMoveToObject(GetObjectByTag("SashaSpawn", 0), 0, 1.0);
			}
		}
		else {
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
}
