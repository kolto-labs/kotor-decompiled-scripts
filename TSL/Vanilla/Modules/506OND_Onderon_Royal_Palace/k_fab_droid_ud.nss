#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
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
								float float1 = 10.0;
								int int3 = 1;
								object oNearest;
								object object2 = OBJECT_SELF;
								if (GetIsObjectValid(object2)) {
									effect efVisual = EffectVisualEffect(3011, 0);
									effect eVisual = EffectVisualEffect(1021, 0);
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
											DelayCommand(float2, ApplyEffectToObject(0, eVisual, oNearest, 1.0));
											float2 = (float2 + 0.17);
										}
										(int5++);
										oNearest = GetNearestObject(1, object2, int5);
									}
									ApplyEffectToObject(0, EffectVisualEffect(1008, 0), object2, 0.0);
								}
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
