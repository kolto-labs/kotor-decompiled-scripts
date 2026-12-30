#include "k_inc_generic_v1"
#include "k_inc_debug"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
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
										else {
											if (int1 == 135) {
												object oKor35_captive5 = GetObjectByTag("kor35_captive5", 0);
												object object3 = GetItemPossessedBy(OBJECT_SELF, "g_w_lghtsbr02");
												if (GetIsObjectValid(object3)) {
													ClearAllActions();
													ActionEquipItem(object3, 4, 0);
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
