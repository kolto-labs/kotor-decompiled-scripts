#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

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
								object oTar03_gangtalker = GetObjectByTag("tar03_gangtalker", 0);
								object oAttacker = GetLastAttacker(OBJECT_SELF);
								SignalEvent(oTar03_gangtalker, EventUserDefined(2000));
								AssignCommand(oAttacker, ClearAllActions());
								Db_PostString(("CLEARING " + GetTag(oAttacker)), 5, 5, 5.0);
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
