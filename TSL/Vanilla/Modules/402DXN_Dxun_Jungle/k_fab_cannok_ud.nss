#include "k_inc_hawk"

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
								if (GetJournalEntry("tcannok") != 0) {
									int int4 = d20(1);
									if (int4 != 1) {
										DestroyObject(GetItemPossessedBy(OBJECT_SELF, "g_w_fraggren01"), 0.0, 0, 0.0, 0);
									}
									if (int4 != 2) {
										DestroyObject(GetItemPossessedBy(OBJECT_SELF, "G_W_BLSTRPSTL001"), 0.0, 0, 0.0, 0);
									}
									if (int4 != 3) {
										DestroyObject(GetItemPossessedBy(OBJECT_SELF, "G_I_ADRNALINE004"), 0.0, 0, 0.0, 0);
									}
									if (int4 != 4) {
										DestroyObject(GetItemPossessedBy(OBJECT_SELF, "K_REPAIR_PART"), 0.0, 0, 0.0, 0);
									}
									if ((int4 != 5) && (!GetLocalBoolean(GetObjectByTag("To_401", 0), 60))) {
										SetLocalBoolean(GetObjectByTag("To_401", 0), 60, 1);
										DestroyObject(GetItemPossessedBy(OBJECT_SELF, "G_I_PazCard_014"), 0.0, 0, 0.0, 0);
									}
								}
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
											if (int1 == 1011) {
											}
											else {
												if (int1 == HOSTILE_RETREAT) {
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
