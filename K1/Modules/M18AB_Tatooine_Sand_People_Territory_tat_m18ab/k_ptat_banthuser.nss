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
					ClearAllActions();
					ActionRandomWalk();
					break;
				case 3:
					ClearAllActions();
					ActionRandomWalk();
					break;
				case 4:
					ClearAllActions();
					ActionPlayAnimation(ANIMATION_LOOPING_PAUSE2, 1.0, 2.0);
					break;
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
					PlaySound("c_bantha_bat1");
					ActionPlayAnimation(ANIMATION_LOOPING_PAUSE2, 1.0, 2.0);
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
