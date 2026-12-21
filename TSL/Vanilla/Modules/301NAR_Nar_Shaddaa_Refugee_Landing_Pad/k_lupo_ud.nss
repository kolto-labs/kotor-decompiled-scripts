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
												if (GetLocalBoolean(OBJECT_SELF, 40)) {
													ClearAllActions();
													object oComputerpanel = GetObjectByTag("computerpanel", 0);
													vector vPosition = GetPosition(oComputerpanel);
													ActionDoCommand(SetFacingPoint(vPosition));
													AssignCommand(OBJECT_SELF, SetLockOrientationInDialog(OBJECT_SELF, 1));
													ActionPlayAnimation(15, 1.0, (-1.0));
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
