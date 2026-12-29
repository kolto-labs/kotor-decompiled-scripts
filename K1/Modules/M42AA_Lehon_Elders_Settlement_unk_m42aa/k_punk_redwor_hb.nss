#include "k_inc_gen_leh"
#include "k_inc_util_old"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		object oNearestUnk42_wpworship = GetNearestObjectByTag("unk42_wpworship", OBJECT_SELF, 1);
		if ((!GetIsInConversation(OBJECT_SELF)) && (!GetGlobalBoolean("Unk_RedHostile"))) {
			ActionPlayAnimation(4, 1.0, 10.0);
		}
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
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
