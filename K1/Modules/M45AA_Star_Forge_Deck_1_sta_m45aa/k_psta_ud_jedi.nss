#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		object oSta45a_Sith01 = GetObjectByTag("sta45a_Sith01", 0);
		object oSta45a_Sith02 = GetObjectByTag("sta45a_Sith02", 0);
		object oSta45a_Sith03 = GetObjectByTag("sta45a_Sith03", 0);
		object oSta45a_Sith04 = GetObjectByTag("sta45a_Sith04", 0);
		string sTag = GetTag(OBJECT_SELF);
		string string3 = GetStringRight(sTag, 1);
		object object9 = GetNearestObjectByTag((("STA_RETURN" + string3) + "_WP"), OBJECT_SELF, 1);
		location lLocation = GetLocation(object9);
		if ((((((!GetIsObjectValid(oSta45a_Sith01)) && (!GetIsObjectValid(oSta45a_Sith02))) && (!GetIsObjectValid(oSta45a_Sith03))) && (!GetIsObjectValid(oSta45a_Sith04))) || (((GetIsDead(oSta45a_Sith01) && GetIsDead(oSta45a_Sith02)) && GetIsDead(oSta45a_Sith03)) && GetIsDead(oSta45a_Sith04)))) {
			if ((GetDistanceToObject(object9) > 1.0)) {
				ClearAllActions();
				ActionMoveToLocation(lLocation, 0);
			}
			else {
				SetFacing(GetFacing(object9));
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
