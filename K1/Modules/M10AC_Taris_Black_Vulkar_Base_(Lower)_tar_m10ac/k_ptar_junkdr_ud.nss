#include "k_inc_generic"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		object oTar10_dockdoor = GetObjectByTag("tar10_dockdoor", 0);
		if (GetDistanceBetween(OBJECT_SELF, oTar10_dockdoor) < 2.0) {
			ApplyEffectToObject(0, EffectDeath(1, 1), OBJECT_SELF, 0.0);
			SetLocked(oTar10_dockdoor, 0);
			AssignCommand(oTar10_dockdoor, ActionOpenDoor(oTar10_dockdoor));
		}
		else {
			GN_ResetDroidDeactivationState(OBJECT_SELF);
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
							ApplyEffectToObject(0, EffectDeath(1, 1), GetLastAttacker(OBJECT_SELF), 0.0);
							ApplyEffectToObject(0, EffectDeath(1, 1), OBJECT_SELF, 0.0);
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
