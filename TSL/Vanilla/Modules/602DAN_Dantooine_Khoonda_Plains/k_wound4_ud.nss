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
											if ((nUser == 1011)) {
												if ((GetGlobalNumber("602DAN_Wounded4_State") < 2)) {
													AssignCommand(OBJECT_SELF, ClearAllActions());
													SetOrientOnClick(OBJECT_SELF, 0);
													SetLockOrientationInDialog(OBJECT_SELF, 1);
													AssignCommand(OBJECT_SELF, ActionPlayAnimation(23, 1.0, (-1.0)));
												}
												else {
													AssignCommand(OBJECT_SELF, ClearAllActions());
													AssignCommand(OBJECT_SELF, ActionPlayAnimation(19, 1.0, (-1.0)));
												}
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
}
