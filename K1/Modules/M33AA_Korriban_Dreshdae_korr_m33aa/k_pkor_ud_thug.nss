#include "k_inc_generic"
#include "k_inc_utility"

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
						}
						else {
							if ((int1 == 1007)) {
								int int3 = (GetGlobalNumber("KOR_THUG_DEATH") + 1);
								SetGlobalNumber("KOR_THUG_DEATH", int3);
								if ((int3 >= 4)) {
									SetGlobalBoolean("KOR_THUG_TALK", 0);
									object oKorr_citizenmwlk = GetObjectByTag("korr_citizenmwlk", 0);
									AssignCommand(oKorr_citizenmwlk, GN_WalkWayPoints());
								}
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
											else {
												if ((int1 == 10)) {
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
