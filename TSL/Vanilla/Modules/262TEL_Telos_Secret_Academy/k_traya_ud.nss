#include "k_inc_hawk"

// Prototypes
void sub2(string stringParam1);
void sub1(int intParam1, int intParam2);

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

void sub1(int intParam1, int intParam2) {
	SetLocalBoolean(OBJECT_SELF, intParam1, intParam2);
}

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
							int nCurHP = GetCurrentHitPoints(OBJECT_SELF);
							int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
							int int7 = (nCurHP / nMaxHP);
							if ((nCurHP < 10)) {
								sub1(SW_FLAG_AI_OFF, 1);
								SetCommandable(1, OBJECT_SELF);
								ClearAllEffects();
								ClearAllActions();
								CancelCombat(OBJECT_SELF);
								CancelCombat(GetFirstPC());
								CancelCombat(GetNextPC());
								CancelCombat(GetNextPC());
								AssignCommand(GetFirstPC(), ClearAllActions());
								AssignCommand(GetFirstPC(), ActionWait(1.0));
								if ((!GetLocalBoolean(OBJECT_SELF, 50))) {
									SetLocalBoolean(OBJECT_SELF, 50, 1);
									DelayCommand(1.0, ClearAllActions());
									DelayCommand(1.0, ChangeToStandardFaction(OBJECT_SELF, 5));
									DelayCommand(1.0, ActionStartConversation(GetFirstPC(), "atrend3", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
									DelayCommand(1.0, SetLocalBoolean(OBJECT_SELF, 50, 0));
								}
							}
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
