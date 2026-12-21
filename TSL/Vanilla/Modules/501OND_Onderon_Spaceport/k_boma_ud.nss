#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((!GetLocalBoolean(OBJECT_SELF, 59))) {
			return;
		}
		object oBomaSounds;
		if ((!GetLocalBoolean(OBJECT_SELF, 60))) {
			oBomaSounds = GetObjectByTag("BomaSounds2", 0);
			SetLocalBoolean(OBJECT_SELF, 60, 1);
			PlayAnimation(10072, 1.0, 1.0);
		}
		else {
			oBomaSounds = GetObjectByTag("BomaSounds", 0);
			SetLocalBoolean(OBJECT_SELF, 60, 0);
			PlayAnimation(10268, 1.0, 1.0);
		}
		SoundObjectPlay(oBomaSounds);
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
								object oBeast_rider = GetObjectByTag("beast_rider", 0);
								SetLocalBoolean(oBeast_rider, 31, 1);
								DelayCommand(2.0, AssignCommand(GetFirstPC(), ActionStartConversation(oBeast_rider, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
								DelayCommand(2.1, AssignCommand(oBeast_rider, ActionJumpToObject(GetObjectByTag("wp_bstrdr_return", 0), 1)));
								DelayCommand(2.1, AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("sp_beast_rider", 0), 1)));
								DelayCommand(2.1, AssignCommand(GetFirstPC(), ActionMoveToObject(GetObjectByTag("wp_beast_rider", 0), 0, 1.0)));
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
