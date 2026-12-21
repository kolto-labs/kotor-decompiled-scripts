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
					object oNearest = GetNearestCreature(3, 1, GetFirstPC(), 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
					if ((((!GetIsObjectValid(oNearest)) || (GetDistanceBetween(GetFirstPC(), oNearest) > 15.0)) && (GetDistanceBetween(GetFirstPC(), OBJECT_SELF) < 10.0))) {
						UT_NPC_InitConversation(GetTag(OBJECT_SELF), "tar05_zaalbar", OBJECT_INVALID);
					}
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
