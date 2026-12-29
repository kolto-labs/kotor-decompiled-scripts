#include "k_inc_hawk"

// Prototypes
void sub1(string stringParam1);

void sub1(string stringParam1) {
	object object1 = OBJECT_SELF;
	if (GetCommandable(object1)) {
		ClearAllActions();
		CancelCombat(object1);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, object1));
		SetCommandable(0, OBJECT_SELF);
	}
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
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
					effect effect3 = EffectVisualEffect(8000, 0);
					ApplyEffectToObject(1, efVisual, OBJECT_SELF, 2.0);
					DelayCommand(2.0, ApplyEffectToObject(2, effect3, OBJECT_SELF, 2.0));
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
										else {
											if ((int1 == 1011)) {
											}
											else {
												if ((int1 == HOSTILE_RETREAT)) {
													sub1("wp_homebase");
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
