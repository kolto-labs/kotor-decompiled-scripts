#include "k_inc_end"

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
								object oEnd_sith1 = GetObjectByTag("end_sith1", 0);
								object oEnd_sith2 = GetObjectByTag("end_sith2", 0);
								object oEnd_sith3 = GetObjectByTag("end_sith3", 0);
								if ((((GetIsDead(oEnd_sith1) || (!GetIsObjectValid(oEnd_sith1))) && (GetIsDead(oEnd_sith2) || (!GetIsObjectValid(oEnd_sith2)))) && (GetIsDead(oEnd_sith3) || (!GetIsObjectValid(oEnd_sith3))))) {
									SetTraskState(TRASK_ROOM3_DONE);
									SetLocked(GetObjectByTag("end_door05", 0), 0);
									CancelCombat(GetTrask());
									CancelCombat(GetFirstPC());
									DelayCommand(1.0, TalkTrask());
								}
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
