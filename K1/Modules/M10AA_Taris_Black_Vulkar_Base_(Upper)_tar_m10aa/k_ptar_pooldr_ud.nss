#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		object oAreaObject;
		float float1 = 5.0;
		if ((GetDistanceBetween(OBJECT_SELF, GetObjectByTag("vulkarpool", 0)) < float1)) {
			Db_PostString("KABOOM!", 5, 5, 5.0);
			oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
			while (GetIsObjectValid(oAreaObject)) {
				if ((GetTag(oAreaObject) == "vulkarpool")) {
					ApplyEffectToObject(0, EffectDeath(0, 1), oAreaObject, 0.0);
				}
				oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
			}
			SetPlotFlag(OBJECT_SELF, 0);
			ApplyEffectToObject(0, EffectDeath(0, 1), OBJECT_SELF, 0.0);
		}
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
						}
						else {
							if ((int1 == 1007)) {
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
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
