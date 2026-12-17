#include "k_inc_tat"

void main() {
	int nUser = GetUserDefinedEventNumber();
	object object1 = UT_GetNearestPCToObject(OBJECT_SELF);
	if ((nUser == 1001)) {
		if ((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0)) {
			SetFacingPoint(GetPosition(object1));
			ActionPlayAnimation(106, 1.0, 0.0);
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
								SetGlobalBoolean("tat_TanisDead", 1);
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
