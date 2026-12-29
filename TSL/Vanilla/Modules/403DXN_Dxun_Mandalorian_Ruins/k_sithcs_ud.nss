#include "k_inc_hawk"

// Prototypes
void sub1(string stringParam1);

void sub1(string stringParam1) {
	object object1 = OBJECT_SELF;
	if (GetCommandable(object1)) {
		ClearAllActions();
		CancelCombat(object1);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, object1));
		SetCommandable(0, OBJECT_SELF);
	}
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		if (GetMinOneHP(OBJECT_SELF)) {
			if ((GetDistanceToObject2D(GetFirstPC()) < 20.0)) {
				SetMinOneHP(OBJECT_SELF, 0);
			}
		}
	}
	else {
		if ((int1 == 1002)) {
			object oPerceived = GetLastPerceived();
			if ((GetLastPerceptionSeen() && GetIsPartyLeader(oPerceived))) {
				SetMinOneHP(OBJECT_SELF, 0);
			}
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
							if ((GetLocalBoolean(OBJECT_SELF, 63) == 0)) {
								SetLocalBoolean(OBJECT_SELF, 63, 1);
								RemoveEffectByID(OBJECT_SELF, 8000);
								effect efVisual = EffectVisualEffect(8001, 0);
								ApplyEffectToObject(1, efVisual, OBJECT_SELF, 5.0);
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
													sub1("wp_homebase");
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
