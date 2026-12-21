#include "k_inc_kas"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		object oKas22_rebczer_10 = GetObjectByTag("kas22_rebczer_10", 0);
		object oKas22_rebczer_11 = GetObjectByTag("kas22_rebczer_11", 0);
		object oKas22_rebczer_12 = GetObjectByTag("kas22_rebczer_12", 0);
		if (((((GetIsObjectValid(oKas22_rebczer_10) == 0) && (GetIsObjectValid(oKas22_rebczer_11) == 0)) && (GetIsObjectValid(oKas22_rebczer_12) == 0)) && (GetRebelFight2Local(OBJECT_SELF) == 1))) {
			object oNearestKas22aa_exit = GetNearestObjectByTag("kas22aa_exit", OBJECT_SELF, 1);
			ClearAllActions();
			CancelCombat(OBJECT_SELF);
			ChangeToStandardFaction(OBJECT_SELF, 5);
			ActionMoveToObject(oNearestKas22aa_exit, 1, 1.0);
			ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
			SetCommandable(0, OBJECT_SELF);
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
