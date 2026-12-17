#include "k_inc_generic"
#include "k_inc_utility"

void PlayAttonBark(int nBark) {
	if ((!GetIsConversationActive())) {
		switch (nBark) {
			case 0:
				BarkString(OBJECT_SELF, 50084);
				break;
			case 1:
				BarkString(OBJECT_SELF, 50083);
				break;
			case 2:
				BarkString(OBJECT_SELF, 50086);
				break;
		}
	}
}

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (((!GetLocalBoolean(OBJECT_SELF, 58)) && GetLocalBoolean(OBJECT_SELF, 57))) {
			SetLocalBoolean(OBJECT_SELF, 58, 1);
			ClearAllActions();
			ActionWait(7.0);
			ActionMoveToObject(GetObjectByTag("WP_ATTON_FUTZ1", 0), 0, 1.0);
			ActionPlayAnimation(102, 1.0, 1.0);
			ActionWait(5.0);
			ActionMoveToObject(GetObjectByTag("WP_ATTON_FUTZ2", 0), 0, 1.0);
			ActionPlayAnimation(103, 1.0, 1.0);
			ActionDoCommand(PlayAttonBark(0));
			ActionWait(4.0);
			ActionMoveToObject(GetObjectByTag("WP_ATTON_FUTZ1", 0), 0, 1.0);
			ActionWait(4.0);
			ActionMoveToObject(GetObjectByTag("WP_ATTON_FUTZ3", 0), 0, 1.0);
			ActionPlayAnimation(15, 1.0, 1.0);
			ActionWait(1.0);
			ActionDoCommand(PlayAttonBark(1));
			ActionPlayAnimation(102, 1.0, 1.0);
			ActionWait(3.0);
			ActionMoveToObject(GetObjectByTag("WP_ADMCON_ATTON", 0), 0, 1.0);
			ActionWait(4.0);
			ActionDoCommand(PlayAttonBark(2));
			ActionPlayAnimation(15, 1.0, 1.0);
			ActionDoCommand(SetLocalBoolean(OBJECT_SELF, 58, 0));
		}
	}
	else {
		if ((nUser == 1002)) {
			if (GetLocalBoolean(OBJECT_SELF, 57)) {
				object oPerceived = GetLastPerceived();
				if ((GetIsPC(oPerceived) && GetLastPerceptionSeen())) {
					ClearAllActions();
					ActionWait(3.0);
					if ((GetGlobalNumber("103PER_Talk_HK50") > 0)) {
						ActionBarkString(50085);
					}
					else {
						ActionBarkString(50082);
					}
				}
			}
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
					SetLocalBoolean(OBJECT_SELF, 58, 1);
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
											if ((nUser == 1011)) {
												SetLocalBoolean(OBJECT_SELF, 58, 0);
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
}
