#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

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
								object oTar03_gangtalker = GetObjectByTag("tar03_gangtalker", 0);
								object oAttacker = GetLastAttacker(OBJECT_SELF);
								SignalEvent(oTar03_gangtalker, EventUserDefined(2000));
								AssignCommand(oAttacker, ClearAllActions());
								Db_PostString(("CLEARING " + GetTag(oAttacker)), 5, 5, 5.0);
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
