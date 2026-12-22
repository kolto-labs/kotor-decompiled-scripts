#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		object oTat20_bantha_01 = GetWaypointByTag("tat20_bantha_01");
		object oTat20_bantha_02 = GetWaypointByTag("tat20_bantha_02");
		int nRandom = Random(7);
		if (((GetIsInCombat(OBJECT_SELF) == 0) && (GetIsInConversation(OBJECT_SELF) == 0))) {
			switch (nRandom) {
				case 0:
					ActionMoveToObject(oTat20_bantha_01, 0, 1.0);
					ActionDoCommand(SetFacing(GetFacing(oTat20_bantha_01)));
					ActionPlayAnimation(ANIMATION_LOOPING_GET_MID, 1.0, 5.0);
					ActionDoCommand(SetCommandable(1, OBJECT_SELF));
					SetCommandable(0, OBJECT_SELF);
					break;
				case 1:
					ActionMoveToObject(oTat20_bantha_02, 0, 1.0);
					ActionDoCommand(SetFacing(GetFacing(oTat20_bantha_02)));
					ActionPlayAnimation(ANIMATION_LOOPING_GET_MID, 1.0, 5.0);
					ActionDoCommand(SetCommandable(1, OBJECT_SELF));
					SetCommandable(0, OBJECT_SELF);
					break;
				case 2:
					ActionMoveToObject(oTat20_bantha_01, 0, 1.0);
					ActionDoCommand(SetFacing(GetFacing(oTat20_bantha_01)));
					ActionPlayAnimation(ANIMATION_LOOPING_GET_LOW, 1.0, 5.0);
					ActionDoCommand(SetCommandable(1, OBJECT_SELF));
					SetCommandable(0, OBJECT_SELF);
					break;
				case 3:
					ActionMoveToObject(oTat20_bantha_02, 0, 1.0);
					ActionDoCommand(SetFacing(GetFacing(oTat20_bantha_02)));
					ActionPlayAnimation(ANIMATION_LOOPING_GET_LOW, 1.0, 5.0);
					ActionDoCommand(SetCommandable(1, OBJECT_SELF));
					SetCommandable(0, OBJECT_SELF);
					break;
				case 4:
				case 5:
				case 6:
			}
		}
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
