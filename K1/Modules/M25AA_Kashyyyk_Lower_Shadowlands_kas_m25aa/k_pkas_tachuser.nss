#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		object oNPC = GetPartyMemberByIndex(0);
		object oMember = GetPartyMemberByIndex(1);
		object oMember2 = GetPartyMemberByIndex(2);
		if (GetIsEnemy(oNPC, OBJECT_SELF) == FALSE) {
			if ((GetIsObjectValid(oNPC) == TRUE) && (GetDistanceToObject(oNPC) < 40.0)) {
				ClearAllActions();
				ActionMoveAwayFromObject(oNPC, 1, 40.0);
				PlaySound("c_tach_bat1");
			}
			else {
				if ((GetIsObjectValid(oMember) == TRUE) && (GetDistanceToObject(oMember) < 40.0)) {
					ClearAllActions();
					ActionMoveAwayFromObject(oMember, 1, 40.0);
					PlaySound("c_tach_bat1");
				}
				else {
					if ((GetIsObjectValid(oMember2) == TRUE) && (GetDistanceToObject(oMember2) < 40.0)) {
						ClearAllActions();
						ActionMoveAwayFromObject(oMember2, 1, 40.0);
						PlaySound("c_tach_bat1");
					}
					else {
						ClearAllActions();
						ActionRandomWalk();
					}
				}
			}
		}
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
					UT_DoAmbientReaction("c_tach_bat1");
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
