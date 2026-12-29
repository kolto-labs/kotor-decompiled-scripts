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
		if ((GetGlobalNumber("403DXN_Camp_Visited") == 2)) {
			object oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move3", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			ActionWait(6.0);
			oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move2", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			ActionWait(1.0);
			ActionPlayAnimation(15, 1.0, 1.0);
			ActionBarkString(49458);
			ActionWait(4.0);
			ActionPlayAnimation(11, 1.0, 1.0);
			ActionWait(3.0);
			oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move1", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			ActionWait(4.0);
			ActionPlayAnimation(11, 1.0, 1.0);
			ActionWait(3.0);
			ActionPlayAnimation(11, 1.0, 1.0);
			ActionWait(4.0);
			oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move4", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			ActionPlayAnimation(15, 1.0, 1.0);
			ActionWait(6.0);
			oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move3", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			oWp_mandalore_move5 = GetObjectByTag("wp_mandalore_move5", 0);
			ActionMoveToObject(oWp_mandalore_move5, 0, 1.0);
			ActionWait(1.0);
			ActionPlayAnimation(15, 1.0, 1.0);
			ActionWait(3.0);
			ActionPlayAnimation(11, 1.0, 1.0);
			ActionWait(10.0);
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
