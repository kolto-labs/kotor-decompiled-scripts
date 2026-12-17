#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((GetIsInConversation(OBJECT_SELF) == 0)) {
			object oNearestSwpBike2 = GetNearestObjectByTag("SwpBike2", OBJECT_SELF, 1);
			int nRandom = Random(6);
			ClearAllActions();
			SetFacingPoint(GetPosition(oNearestSwpBike2));
			switch (nRandom) {
				case 0:
					ActionPlayAnimation(102, 1.0, 0.0);
					break;
				case 1:
					ActionPlayAnimation(10, 1.0, 5.0);
					break;
				case 2:
					ActionPlayAnimation(11, 1.0, 5.0);
					break;
				case 3:
					ActionPlayAnimation(101, 1.0, 0.0);
					break;
				case 4:
					ActionPlayAnimation(100, 1.0, 0.0);
					break;
				case 5:
					ActionPlayAnimation(107, 1.0, 0.0);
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
