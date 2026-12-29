#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 666)) {
		if (((GetGlobalNumber("Ebo_sasha_State") >= 20) && (GetGlobalNumber("Ebo_sasha_State") < 40))) {
			ClearAllActions();
			NoClicksFor(0.4);
			DelayCommand(0.2, ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0));
		}
	}
	else {
		if ((int1 == 667)) {
			if ((GetIsConversationActive() == 0)) {
				ActionMoveToObject(GetObjectByTag("SashaSpawn", 0), 0, 1.0);
			}
		}
		else {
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
												else {
													if ((int1 == HOSTILE_RETREAT)) {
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
