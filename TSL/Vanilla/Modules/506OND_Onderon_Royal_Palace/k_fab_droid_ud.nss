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
								float float1 = 10.0;
								int int3 = 1;
								object oNearest;
								object object2 = OBJECT_SELF;
								if (GetIsObjectValid(object2)) {
									effect efVisual = EffectVisualEffect(3011, 0);
									effect effect3 = EffectVisualEffect(1021, 0);
									effect efBeam = EffectBeam(2038, object2, 1, 0);
									effect efDamage;
									oNearest = GetNearestObject(1, object2, 1);
									int int5 = 1;
									int int6 = 20;
									float float2 = 0.3;
									AssignCommand(object2, ActionPlayAnimation(202, 1.0, 0.0));
									DelayCommand(0.3, ApplyEffectAtLocation(0, efVisual, GetLocation(object2), 0.0));
									while ((GetIsObjectValid(oNearest) && (GetDistanceBetween(oNearest, object2) <= float1))) {
										if (((int3 == 1) || GetIsEnemy(oNearest, GetFirstPC()))) {
											efDamage = EffectDamage(int6, 128, 0);
											DelayCommand(float2, ApplyEffectToObject(0, efDamage, oNearest, 0.0));
											DelayCommand(float2, ApplyEffectToObject(1, efBeam, oNearest, 1.0));
											DelayCommand(float2, ApplyEffectToObject(0, effect3, oNearest, 1.0));
											float2 = (float2 + 0.17);
										}
										(int5++);
										oNearest = GetNearestObject(1, object2, int5);
									}
									ApplyEffectToObject(0, EffectVisualEffect(1008, 0), object2, 0.0);
								}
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
