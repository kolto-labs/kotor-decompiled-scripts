#include "k_inc_gen_leh"
#include "k_inc_util_old"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		object oWorship = GetNearestObjectByTag("unk42_wpworship", OBJECT_SELF, 1);
		if (((!GetIsInConversation(OBJECT_SELF)) && (!GetGlobalBoolean("Unk_RedHostile")))) {
			ActionPlayAnimation(ANIMATION_LOOPING_WORSHIP, 1.0, 10.0);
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
