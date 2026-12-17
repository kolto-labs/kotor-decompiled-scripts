#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		object oNPC = GetPartyMemberByIndex(0);
		object oPartyMember = GetPartyMemberByIndex(1);
		object object5 = GetPartyMemberByIndex(2);
		if ((GetIsEnemy(oNPC, OBJECT_SELF) == 0)) {
			if (((GetIsObjectValid(oNPC) == 1) && (GetDistanceToObject(oNPC) < 40.0))) {
				ClearAllActions();
				ActionMoveAwayFromObject(oNPC, 1, 40.0);
				PlaySound("c_tach_bat1");
			}
			else {
				if (((GetIsObjectValid(oPartyMember) == 1) && (GetDistanceToObject(oPartyMember) < 40.0))) {
					ClearAllActions();
					ActionMoveAwayFromObject(oPartyMember, 1, 40.0);
					PlaySound("c_tach_bat1");
				}
				else {
					if (((GetIsObjectValid(object5) == 1) && (GetDistanceToObject(object5) < 40.0))) {
						ClearAllActions();
						ActionMoveAwayFromObject(object5, 1, 40.0);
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
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
					UT_DoAmbientReaction("c_tach_bat1");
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
