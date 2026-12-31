#include "k_inc_ai_old"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		AurPostString("Heart beating", 5, 9, 5.0);
		if (GetLocalBoolean(GetObjectByTag("utildroid_mk3", 0), 30)) {
			AurPostString("Moving droids to PC's location", 5, 10, 5.0);
		}
		GN_OldDetermineCombatRound(OBJECT_INVALID);
		ActionForceMoveToLocation(GetLocation(GetFirstPC()), 0, 30.0);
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
