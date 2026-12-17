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
												object oComputerPanel = GetObjectByTag("ComputerPanel", 0);
												if (GetIsObjectValid(oComputerPanel)) {
													location lLocation = GetLocation(oComputerPanel);
													vector struct2 = GetPositionFromLocation(lLocation);
													object oBithstst = GetObjectByTag("Bithstst", 0);
													if (GetIsObjectValid(oBithstst)) {
														AssignCommand(oBithstst, SetFacingPoint(struct2));
														AssignCommand(oBithstst, ActionPlayAnimation(15, 1.0, (-1.0)));
														AssignCommand(oBithstst, SetLockOrientationInDialog(oComputerPanel, 1));
													}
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
