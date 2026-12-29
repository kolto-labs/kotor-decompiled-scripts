#include "k_inc_generic"
#include "k_inc_utility"

object sub1(int intParam1);

object sub1(int intParam1) {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object object7;
	int int1 = 0;
	int nRandom;
	int int3 = 0;
	int int4 = 0;
	int int5 = 0;
	if (GetIsObjectValid(oMember) && (GetCurrentHitPoints(oMember) > 0)) {
		if ((intParam1 == 0) || (!GetIsDebilitated(oMember))) {
			(int1++);
			int4 = 1;
		}
	}
	if (GetIsObjectValid(oMember2) && (GetCurrentHitPoints(oMember2) > 0)) {
		if ((intParam1 == 0) || (!GetIsDebilitated(oMember))) {
			(int1++);
			int5 = 1;
		}
	}
	if (GetIsObjectValid(oNPC) && (GetCurrentHitPoints(oNPC) > 0)) {
		if ((intParam1 == 0) || (!GetIsDebilitated(oMember))) {
			(int1++);
			int3 = 1;
		}
	}
	if (int1 == 0) {
		object7 = OBJECT_INVALID;
	}
	else {
		if (int1 == 1) {
			if (int4 == 1) {
				object7 = oMember;
			}
			else {
				if (int5 == 1) {
					object7 = oMember2;
				}
				else {
					if (int3 == 1) {
						object7 = oNPC;
					}
				}
			}
		}
		else {
			if (int1 == 2) {
				nRandom = d100(1);
				if ((int3 == 1) && (int4 == 1)) {
					if (nRandom > 50) {
						object7 = oNPC;
					}
					else {
						object7 = oMember;
					}
				}
				else {
					if ((int3 == 1) && (int5 == 1)) {
						if (nRandom > 50) {
							object7 = oNPC;
						}
						else {
							object7 = oMember2;
						}
					}
					else {
						if ((int4 == 1) && (int5 == 1)) {
							if (nRandom > 50) {
								object7 = oMember;
							}
							else {
								object7 = oMember2;
							}
						}
					}
				}
			}
			else {
				if (int1 == 3) {
					nRandom = d100(1);
					if (nRandom <= 33) {
						object7 = oNPC;
					}
					else {
						if ((nRandom > 33) && (nRandom <= 66)) {
							object7 = oMember;
						}
						else {
							if ((nRandom > 66) && (nRandom <= 100)) {
								object7 = oMember2;
							}
						}
					}
				}
			}
		}
	}
	if (GetSoloMode()) {
		object7 = oNPC;
	}
	return object7;
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	object object1 = sub1(0);
	if (int1 == 1001) {
		if ((!GetIsInCombat(OBJECT_SELF)) && (GetDistanceToObject(object1) >= 15.0)) {
			ActionMoveToObject(object1, 1, 13.0);
		}
		else {
			if ((!GetIsInCombat(OBJECT_SELF)) && (GetDistanceToObject(object1) < 15.0)) {
				ClearAllActions();
				ActionAttack(object1, 0);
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
