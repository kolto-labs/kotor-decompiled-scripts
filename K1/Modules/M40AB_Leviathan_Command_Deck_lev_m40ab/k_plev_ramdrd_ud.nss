#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		object oLev40_storage = GetObjectByTag("lev40_storage", 0);
		if ((GetDistanceBetween(OBJECT_SELF, oLev40_storage) < 3.0)) {
			ApplyEffectToObject(0, EffectDeath(0, 1), OBJECT_SELF, 0.0);
			AssignCommand(oLev40_storage, ActionOpenDoor(oLev40_storage));
		}
		else {
			GN_ResetDroidDeactivationState(OBJECT_SELF);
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
