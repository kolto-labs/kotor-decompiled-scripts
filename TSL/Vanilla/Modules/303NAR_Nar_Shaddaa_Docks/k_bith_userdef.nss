#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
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
										else {
											if ((int1 == 1011)) {
												object oComputerPanel = GetObjectByTag("ComputerPanel", 0);
												if (GetIsObjectValid(oComputerPanel)) {
													location location1 = GetLocation(oComputerPanel);
													vector struct2 = GetPositionFromLocation(location1);
													object oBithstst = GetObjectByTag("Bithstst", 0);
													if (GetIsObjectValid(oBithstst)) {
														AssignCommand(oBithstst, SetFacingPoint(struct2));
														AssignCommand(oBithstst, ActionPlayAnimation(15, 1.0, (-1.0)));
														AssignCommand(oBithstst, SetLockOrientationInDialog(oComputerPanel, 1));
													}
												}
											}
											else {
												if ((int1 == HOSTILE_RETREAT)) {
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
