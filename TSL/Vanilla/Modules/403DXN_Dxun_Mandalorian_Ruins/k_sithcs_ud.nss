#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (GetMinOneHP(OBJECT_SELF)) {
			if ((GetDistanceToObject2D(GetFirstPC()) < 20.0)) {
				SetMinOneHP(OBJECT_SELF, 0);
			}
		}
	}
	else {
		if ((nUser == 1002)) {
			object oPerceived = GetLastPerceived();
			if ((GetLastPerceptionSeen() && GetIsPartyLeader(oPerceived))) {
				SetMinOneHP(OBJECT_SELF, 0);
			}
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
							if ((GetLocalBoolean(OBJECT_SELF, 63) == 0)) {
								SetLocalBoolean(OBJECT_SELF, 63, 1);
								RemoveEffectByID(OBJECT_SELF, 8000);
								effect efVisual = EffectVisualEffect(8001, 0);
								ApplyEffectToObject(1, efVisual, OBJECT_SELF, 5.0);
							}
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
