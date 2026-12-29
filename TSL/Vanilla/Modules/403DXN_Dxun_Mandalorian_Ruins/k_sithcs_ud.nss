#include "k_inc_hawk"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (GetMinOneHP(OBJECT_SELF)) {
			if (GetDistanceToObject2D(GetFirstPC()) < 20.0) {
				SetMinOneHP(OBJECT_SELF, 0);
			}
		}
	}
	else {
		if (int1 == 1002) {
			object oPerceived = GetLastPerceived();
			if (GetLastPerceptionSeen() && GetIsPartyLeader(oPerceived)) {
				SetMinOneHP(OBJECT_SELF, 0);
			}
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
							if (GetLocalBoolean(OBJECT_SELF, 63) == FALSE) {
								SetLocalBoolean(OBJECT_SELF, 63, 1);
								RemoveEffectByID(OBJECT_SELF, 8000);
								effect efVisual = EffectVisualEffect(8001, 0);
								ApplyEffectToObject(1, efVisual, OBJECT_SELF, 5.0);
							}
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
										else {
											if (int1 == 1011) {
											}
											else {
												if (int1 == HOSTILE_RETREAT) {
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
