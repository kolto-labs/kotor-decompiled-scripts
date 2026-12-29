#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		if (GetGlobalBoolean("KOR_END_HOSTILE")) {
			DestroyObject(OBJECT_SELF, 0.0, 1, 0.0);
		}
		if ((!GetIsInConversation(OBJECT_SELF))) {
			ClearAllActions();
			object oK35_plc_libryf = GetObjectByTag("k35_plc_libryf", 0);
			vector vPosition = GetPosition(oK35_plc_libryf);
			SetFacingPoint(vPosition);
			ActionPlayAnimation(15, 1.0, 5.0);
		}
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
