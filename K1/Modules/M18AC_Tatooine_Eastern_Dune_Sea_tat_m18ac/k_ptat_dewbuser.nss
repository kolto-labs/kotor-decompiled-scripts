#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		int nRandom = Random(5);
		if ((GetIsInCombat(OBJECT_SELF) == 0)) {
			switch (nRandom) {
				case 0:
				case 1:
				case 2:
				case 3:
					ClearAllActions();
					ActionRandomWalk();
					break;
				case 4:
				{
					object oNearest = GetNearestObjectByTag(GetTag(OBJECT_SELF), OBJECT_SELF, 1);
					if ((((((GetDistanceToObject(oNearest) > 0.0) && (GetDistanceToObject(oNearest) < 10.0)) && (GetIsInCombat(OBJECT_SELF) == 0)) && (GetIsInCombat(oNearest) == 0)) && (Random(2) == 0))) {
						ClearAllActions();
						AssignCommand(oNearest, ClearAllActions());
						AssignCommand(oNearest, ActionMoveToObject(OBJECT_SELF, 1, 1.0));
						AssignCommand(oNearest, ActionPlayAnimation(ANIMATION_FIREFORGET_TAUNT, 1.0, 0.0));
						ActionMoveToObject(oNearest, 1, 1.0);
						ActionPlayAnimation(ANIMATION_FIREFORGET_TAUNT, 1.0, 0.0);
					}
					else {
						ClearAllActions();
						ActionPlayAnimation(ANIMATION_FIREFORGET_TAUNT, 1.0, 0.0);
					}
					break;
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
					ClearAllActions();
					PlaySound("c_ronto_bat1");
					ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY1, 1.0, 0.0);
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
