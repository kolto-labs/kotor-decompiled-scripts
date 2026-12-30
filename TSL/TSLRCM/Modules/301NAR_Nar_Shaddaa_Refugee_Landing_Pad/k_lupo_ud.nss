#include "k_inc_generic"
#include "k_inc_utility"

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
