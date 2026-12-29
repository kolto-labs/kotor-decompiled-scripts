#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		if (((!GN_GetIsFighting(OBJECT_SELF)) && (GetDistanceBetween(OBJECT_SELF, GetObjectByTag("tar03_wpcanpost", 0)) > 2.0))) {
			UT_PlotMoveObject(GetObjectByTag("tar03_wpcanpost", 0), 0);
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
