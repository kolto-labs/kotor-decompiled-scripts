#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		object oKor33_shaardan = GetObjectByTag("kor33_shaardan", 0);
		if (((!UT_GetTalkedToBooleanFlag(OBJECT_SELF)) && (!GetIsInConversation(oKor33_shaardan)))) {
			ClearAllActions();
			Db_PostString("Heartbeat", 10, 10, 5.0);
			ActionPlayAnimation(6, 1.0, 6.0);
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
											if ((nUser == 101)) {
												object oK33a_way_shavic = GetObjectByTag("k33a_way_shavic", 0);
												if (GetIsObjectValid(oK33a_way_shavic)) {
													ClearAllActions();
													ActionMoveToObject(oK33a_way_shavic, 1, 1.0);
													ActionDoCommand(Db_PostString("Way exists", 10, 10, 5.0));
													ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
												}
												else {
													Db_PostString("Way doesn't exist", 10, 10, 5.0);
												}
											}
											else {
												if ((nUser == 102)) {
													object object5 = GetObjectByTag("kor33_shaardan", 0);
													ActionAttack(object5, 0);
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
