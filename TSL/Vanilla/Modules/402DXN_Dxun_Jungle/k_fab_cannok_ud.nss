#include "k_inc_generic"
#include "k_inc_utility"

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
								if ((GetJournalEntry("tcannok") != 0)) {
									int int4 = d20(1);
									if ((int4 != 1)) {
										DestroyObject(GetItemPossessedBy(OBJECT_SELF, "g_w_fraggren01"), 0.0, 0, 0.0, 0);
									}
									if ((int4 != 2)) {
										DestroyObject(GetItemPossessedBy(OBJECT_SELF, "G_W_BLSTRPSTL001"), 0.0, 0, 0.0, 0);
									}
									if ((int4 != 3)) {
										DestroyObject(GetItemPossessedBy(OBJECT_SELF, "G_I_ADRNALINE004"), 0.0, 0, 0.0, 0);
									}
									if ((int4 != 4)) {
										DestroyObject(GetItemPossessedBy(OBJECT_SELF, "K_REPAIR_PART"), 0.0, 0, 0.0, 0);
									}
									if (((int4 != 5) && (!GetLocalBoolean(GetObjectByTag("To_401", 0), 60)))) {
										SetLocalBoolean(GetObjectByTag("To_401", 0), 60, 1);
										DestroyObject(GetItemPossessedBy(OBJECT_SELF, "G_I_PazCard_014"), 0.0, 0, 0.0, 0);
									}
								}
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
