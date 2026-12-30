#include "k_inc_hawk"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if ((GetStandardFaction(OBJECT_SELF) == 22) && (!GetIsInCombat(OBJECT_SELF, 0))) {
			object oCircleMandalorian = GetObjectByTag("CircleMandalorian", 0);
			object oTarget = GetObjectByTag("CircleMandalorian", 1);
			AssignCommand(oCircleMandalorian, ActionAttack(oTarget, 0));
			AssignCommand(oTarget, ActionAttack(oCircleMandalorian, 0));
		}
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
