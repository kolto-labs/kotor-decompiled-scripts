#include "k_inc_hawk"

// Prototypes
void sub2(string stringParam1);
void sub1();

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

void sub1() {
	if ((!GetLocalBoolean(OBJECT_SELF, 40))) {
		return;
	}
	ClearAllActions();
	int nRandom = Random(3);
	if ((nRandom == 0)) {
		ActionPlayAnimation(108, 1.0, 1.0);
	}
	DelayCommand(IntToFloat((Random(10) + 3)), AssignCommand(OBJECT_SELF, ActionDoCommand(sub1())));
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		sub1();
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
								object oWp_ponlar = GetObjectByTag("wp_ponlar", 0);
								int nLocal = GetLocalNumber(oWp_ponlar, 20);
								if (((nLocal >= 2) && (!GetLocalBoolean(oWp_ponlar, 41)))) {
									SetGlobalFadeOut(0.0, 2.0, 0.0, 0.0, 0.0);
									int int6 = 0;
									object oOnd_soldier_riot;
									int6 = 0;
									while ((int6 <= 8)) {
										oOnd_soldier_riot = GetObjectByTag("mp_crowd_vaklu", int6);
										DelayCommand(2.0, DestroyObject(oOnd_soldier_riot, 0.0, 1, 0.0, 0));
										(int6++);
									}
									int6 = 0;
									while ((int6 <= 8)) {
										oOnd_soldier_riot = GetObjectByTag("mp_crowd", int6);
										DelayCommand(2.0, DestroyObject(oOnd_soldier_riot, 0.0, 1, 0.0, 0));
										(int6++);
									}
									DelayCommand(2.0, DestroyObject(GetObjectByTag("ponlar", 0), 0.0, 1, 0.0, 0));
									DelayCommand(2.0, DestroyObject(GetObjectByTag("mp_psoldier", 0), 0.0, 1, 0.0, 0));
									int6 = 0;
									while ((int6 <= 8)) {
										oOnd_soldier_riot = GetObjectByTag("ond_soldier_riot", int6);
										DelayCommand(2.0, DestroyObject(oOnd_soldier_riot, 0.0, 1, 0.0, 0));
										(int6++);
									}
									DelayCommand(2.0, SetGlobalFadeIn(0.0, 2.0, 0.0, 0.0, 0.0));
								}
								else {
									SetLocalNumber(oWp_ponlar, 20, (nLocal + 1));
								}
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
