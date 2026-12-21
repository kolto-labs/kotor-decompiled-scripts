#include "k_inc_generic_v1"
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
											if ((nUser == 135)) {
												object oKor35_captive5 = GetObjectByTag("kor35_captive5", 0);
												object oItem = GetItemPossessedBy(OBJECT_SELF, "g_w_lghtsbr02");
												if (GetIsObjectValid(oItem)) {
													ClearAllActions();
													ActionEquipItem(oItem, 4, 0);
													Db_PostString("Sword valid", 10, 10, 4.0);
												}
												else {
													Db_PostString("Sword not valid", 10, 10, 4.0);
												}
												DelayCommand(0.5, GN_DetermineCombatRound(oKor35_captive5));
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
