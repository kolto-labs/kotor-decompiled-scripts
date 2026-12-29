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
		if ((!GetLocalBoolean(OBJECT_SELF, 59))) {
			return;
		}
		ActionPlayAnimation(108, 1.0, 1.0);
		object oBomaSounds;
		if ((!GetLocalBoolean(OBJECT_SELF, 60))) {
			oBomaSounds = GetObjectByTag("BomaSounds2", 0);
			SetLocalBoolean(OBJECT_SELF, 60, 1);
		}
		else {
			oBomaSounds = GetObjectByTag("BomaSounds", 0);
			SetLocalBoolean(OBJECT_SELF, 60, 0);
		}
		SoundObjectPlay(oBomaSounds);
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
								DelayCommand(2.0, AssignCommand(GetFirstPC(), ActionStartConversation(GetObjectByTag("beast_rider", 0), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
								DelayCommand(2.1, AssignCommand(GetObjectByTag("beast_rider", 0), ActionJumpToObject(GetObjectByTag("wp_bstrdr_return", 0), 1)));
								DelayCommand(2.1, AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("sp_beast_rider", 0), 1)));
								DelayCommand(2.1, AssignCommand(GetFirstPC(), ActionMoveToObject(GetObjectByTag("wp_beast_rider", 0), 0, 1.0)));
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
