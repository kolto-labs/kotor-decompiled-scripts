#include "k_inc_gensupport"
#include "k_inc_grenade"

void main() {
	if (!GetIsObjectValid(OBJECT_SELF)) {
		return;
	}
	int nLocal = GetLocalNumber(OBJECT_SELF, SW_NUMBER_HEALERAI_THRESHOLD);
	if (nLocal < 1) {
		nLocal = 20;
	}
	int int4 = 15;
	int int5 = 0;
	location location1 = GetLocation(OBJECT_SELF);
	float fFacing = GetFacing(OBJECT_SELF);
	vector struct2 = GetPositionFromLocation(location1);
	struct2.z = (struct2.z + 2.0);
	location location3 = Location(struct2, fFacing);
	object oShapeObject = GetFirstObjectInShape(4, 4.0, location1, 0, 65, [0.0,0.0,0.0]);
	while (GetIsObjectValid(oShapeObject) && (nLocal > 0)) {
		{
			int int7 = GetStandardFaction(oShapeObject);
			if ((oShapeObject != OBJECT_SELF) && (int7 != 5)) {
			int5 = int4;
			int5 = (int5 - GR_GetGrenadeDC(oShapeObject));
			if (!ReflexSave(oShapeObject, int5, 0, OBJECT_SELF)) {
				ApplyEffectToObject(0, EffectDamage(nLocal, 2, 0), oShapeObject, 0.0);
			}
			else {
				int int11;
				if (GetHasFeat(125, oShapeObject)) {
					int11 = 0;
				}
				else {
					int11 = (nLocal / 2);
				}
				ApplyEffectToObject(0, EffectDamage(int11, 2, 0), oShapeObject, 0.0);
			}
			}
			oShapeObject = GetNextObjectInShape(4, 4.0, location1, 0, 65, [0.0,0.0,0.0]);
		}
	}
	ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), location3, 0.0);
	ClearAllActions();
	if (GetLocalBoolean(OBJECT_SELF, 60)) {
	}
	else {
		DestroyObject(OBJECT_SELF, 0.0, 1, 0.0, 0);
		SetLocalBoolean(OBJECT_SELF, 60, 1);
	}
}
