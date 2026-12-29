#include "k_inc_hawk"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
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
											if (int1 == 1011) {
												if (GetGlobalNumber("602DAN_Wounded3_State") < 2) {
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
}
