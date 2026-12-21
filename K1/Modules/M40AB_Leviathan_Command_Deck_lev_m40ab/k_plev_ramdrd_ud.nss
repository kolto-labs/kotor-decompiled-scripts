#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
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
