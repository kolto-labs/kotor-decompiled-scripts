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
		if (((GetGlobalNumber("503OND_Tobin_Battle") == 1) && (!GetLocalBoolean(OBJECT_SELF, 20)))) {
			SetLocalBoolean(OBJECT_SELF, 20, 1);
			PlayAnimation(10074, 1.0, (-1.0));
		}
		else {
			if (((GetGlobalNumber("503OND_Tobin_Battle") == 2) && GetLocalBoolean(OBJECT_SELF, 20))) {
				SetLocalBoolean(OBJECT_SELF, 20, 0);
				ClearAllActions();
			}
		}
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
