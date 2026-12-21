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
								int nRoomDead = (GetGlobalNumber("END_ROOM5_DEAD") + 1);
								if ((nRoomDead >= ROOM5_DEAD)) {
									SetTraskState(TRASK_DEFAULT);
									SetLocked(GetObjectByTag("end_door16", 0), 0);
									CancelCombat(GetTrask());
									CancelCombat(GetFirstPC());
									TalkTrask();
								}
								SetGlobalNumber("END_ROOM5_DEAD", nRoomDead);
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
