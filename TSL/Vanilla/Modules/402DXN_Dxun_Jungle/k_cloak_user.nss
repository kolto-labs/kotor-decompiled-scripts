#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if ((GetGlobalNumber("403DXN_Camp_Visited") == 0)) {
			return;
		}
		SetLocalBoolean(OBJECT_SELF, 21, 0);
		object oShapeObject = GetFirstObjectInShape(4, 20.0, GetLocation(OBJECT_SELF), 0, 1, [0.0,0.0,0.0]);
		while (GetIsObjectValid(oShapeObject)) {
			if ((GetStandardFaction(oShapeObject) == 1)) {
				if ((!GetLocalBoolean(OBJECT_SELF, 20))) {
					AurPostString("Enemy detected, cloaking", 5, 10, 5.0);
					SetLocalBoolean(OBJECT_SELF, 20, 1);
					effect efVisual = EffectVisualEffect(8002, 0);
					effect eVisual = EffectVisualEffect(8000, 0);
					ApplyEffectToObject(1, efVisual, OBJECT_SELF, 2.0);
					DelayCommand(2.0, ApplyEffectToObject(2, eVisual, OBJECT_SELF, 2.0));
				}
				SetLocalBoolean(OBJECT_SELF, 21, 1);
				break;
			}
			oShapeObject = GetNextObjectInShape(4, 20.0, GetLocation(OBJECT_SELF), 0, 1, [0.0,0.0,0.0]);
		}
		if ((GetLocalBoolean(OBJECT_SELF, 20) && (!GetLocalBoolean(OBJECT_SELF, 21)))) {
			AurPostString("No enemies nearby, decloaking", 5, 10, 5.0);
			SetLocalBoolean(OBJECT_SELF, 20, 0);
			RemoveEffectByID(OBJECT_SELF, 8000);
			effect effect5 = EffectVisualEffect(8001, 0);
			ApplyEffectToObject(1, effect5, OBJECT_SELF, 5.0);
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
