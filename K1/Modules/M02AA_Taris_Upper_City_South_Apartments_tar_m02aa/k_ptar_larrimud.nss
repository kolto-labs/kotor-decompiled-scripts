#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((GetIsConversationActive() == 0)) {
			object oNearestBP_FACING1_WP = GetNearestObjectByTag("BP_FACING1_WP", OBJECT_SELF, 1);
			object oNearestBP_FACING2_WP = GetNearestObjectByTag("BP_FACING2_WP", OBJECT_SELF, 1);
			if ((Random(100) >= 65)) {
				ActionMoveToObject(oNearestBP_FACING1_WP, 0, 0.1);
				ActionDoCommand(SetFacing(GetFacing(oNearestBP_FACING1_WP)));
				ActionDoCommand(PlayAnimation(11, 1.0, 3.0));
			}
			else {
				ActionMoveToObject(oNearestBP_FACING2_WP, 0, 0.1);
				ActionDoCommand(SetFacing(GetFacing(oNearestBP_FACING2_WP)));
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
