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
								int int3 = (GetGlobalNumber("KOR_THUG_DEATH") + 1);
								SetGlobalNumber("KOR_THUG_DEATH", int3);
								if ((int3 >= 4)) {
									SetGlobalBoolean("KOR_THUG_TALK", 0);
									object oKorr_citizenmwlk = GetObjectByTag("korr_citizenmwlk", 0);
									AssignCommand(oKorr_citizenmwlk, GN_WalkWayPoints());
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
											if ((nUser == HOSTILE_RETREAT)) {
												UT_ReturnToBase("wp_homebase");
											}
											else {
												if ((nUser == 10)) {
													object oK33_way_yuthuraexit = GetObjectByTag("k33_way_yuthuraexit", 0);
													ActionMoveToObject(oK33_way_yuthuraexit, 1, 1.0);
													ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
													SetCommandable(0, OBJECT_SELF);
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
