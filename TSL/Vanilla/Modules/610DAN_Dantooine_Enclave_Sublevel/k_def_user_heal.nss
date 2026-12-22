#include "k_inc_ai_old"
#include "k_inc_utility"
#include "k_inc_grenade"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		GN_OldRunHealerAIRoutine(OBJECT_INVALID);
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
								int int4 = 50;
								int int5 = 15;
								int int6 = 0;
								location lLocation = GetLocation(OBJECT_SELF);
								float fFacing = GetFacing(OBJECT_SELF);
								vector struct2 = GetPositionFromLocation(lLocation);
								struct2.z = (struct2.z + 2.0);
								location location3 = Location(struct2, fFacing);
								object oShapeObject = GetFirstObjectInShape(4, 4.0, lLocation, 0, 65, [0.0,0.0,0.0]);
								while ((GetIsObjectValid(oShapeObject) && (int4 > 0))) {
									{
										int int8 = GetStandardFaction(oShapeObject);
										if (((oShapeObject != OBJECT_SELF) && (int8 != 5))) {
										int6 = int5;
										int6 = (int6 - GR_GetGrenadeDC(oShapeObject));
										if ((!ReflexSave(oShapeObject, int6, 0, OBJECT_SELF))) {
											ApplyEffectToObject(0, EffectDamage(int4, 2, 0), oShapeObject, 0.0);
										}
										else {
											int int12;
											if (GetHasFeat(125, oShapeObject)) {
												int12 = 0;
											}
											else {
												int12 = (int4 / 2);
											}
											ApplyEffectToObject(0, EffectDamage(int12, 2, 0), oShapeObject, 0.0);
										}
										}
										oShapeObject = GetNextObjectInShape(4, 4.0, lLocation, 0, 65, [0.0,0.0,0.0]);
									}
								}
								ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), location3, 0.0);
								ClearAllActions();
								DelayCommand(0.1, DestroyObject(OBJECT_SELF, 0.0, 1, 0.0, 0));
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
