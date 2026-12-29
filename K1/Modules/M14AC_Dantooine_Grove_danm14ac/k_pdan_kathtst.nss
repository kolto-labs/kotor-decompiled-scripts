#include "k_inc_dan"

void main() {
	int int1 = GetUserDefinedEventNumber();
	AurPostString(("event " + IntToString(int1)), 5, 4, 5.0);
	if (int1 = 10) {
		ActionPlayAnimation(22, 1.0, 30.0);
		ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(10)));
	}
	else {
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
													AurPostString("flee attempt", 5, 5, 5.0);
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
