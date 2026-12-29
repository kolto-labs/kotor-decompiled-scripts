#include "k_inc_end"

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
								int int3 = (GetGlobalNumber("END_ROOM5_DEAD") + 1);
								if (int3 >= ROOM5_DEAD) {
									SetTraskState(TRASK_DEFAULT);
									SetLocked(GetObjectByTag("end_door16", 0), 0);
									CancelCombat(GetTrask());
									CancelCombat(GetFirstPC());
									TalkTrask();
								}
								SetGlobalNumber("END_ROOM5_DEAD", int3);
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
