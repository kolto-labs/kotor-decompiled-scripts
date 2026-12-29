#include "k_inc_hawk"

// Prototypes
void sub2(string stringParam1);
int sub1(object objectParam1);

void sub2(string stringParam1) {
	object object1 = OBJECT_SELF;
	if (GetCommandable(object1)) {
		ClearAllActions();
		CancelCombat(object1);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, object1));
		SetCommandable(0, OBJECT_SELF);
	}
}

int sub1(object objectParam1) {
	if ((GetCurrentAction(OBJECT_SELF) == 0)) {
		return 1;
	}
	int nLocal = GetLocalNumber(OBJECT_SELF, 0);
	int int4 = ((nLocal * 100) / 5);
	int nRandom = Random(100);
	if ((nRandom < int4)) {
		vector vRandom = GetRandomDestination(OBJECT_SELF, 6);
		float fFacing = GetFacing(OBJECT_SELF);
		SetLocalNumber(OBJECT_SELF, 0, 0);
		location location1 = Location(vRandom, fFacing);
		ActionMoveToLocation(location1, 1);
		return 1;
	}
	else {
		nLocal = (nLocal + 1);
		SetLocalNumber(OBJECT_SELF, 0, nLocal);
		return 0;
	}
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		sub1(OBJECT_INVALID);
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
											if ((int1 == 1011)) {
											}
											else {
												if ((int1 == HOSTILE_RETREAT)) {
													sub2("wp_homebase");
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
