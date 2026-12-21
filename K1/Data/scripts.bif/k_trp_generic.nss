#include "k_inc_debug"

void main() {
	int nDC;
	object oShapeObject;
	int nTrapType = GetTrapBaseType(OBJECT_SELF);
	location lLocation = GetLocation(OBJECT_SELF);
	Db_PostString("Trap Fired", 5, 5, 4.0);
	if ((((nTrapType == 0) || (nTrapType == 1)) || (nTrapType == 2))) {
		if ((nTrapType == 0)) {
			nDC = 15;
		}
		if ((nTrapType == 1)) {
			nDC = 20;
		}
		if ((nTrapType == 2)) {
			nDC = 25;
		}
		effect efStun = EffectStunned();
		oShapeObject = GetFirstObjectInShape(4, 3.3, lLocation, 1, 1, [0.0,0.0,0.0]);
		while (GetIsObjectValid(oShapeObject)) {
			if ((((!WillSave(oShapeObject, 15, 0, OBJECT_SELF)) && (GetRacialType(oShapeObject) != 5)) && (!GetIsNeutral(oShapeObject, OBJECT_SELF)))) {
				ApplyEffectToObject(1, efStun, oShapeObject, RoundsToSeconds(3));
			}
			oShapeObject = GetNextObjectInShape(4, 3.3, lLocation, 1, 1, [0.0,0.0,0.0]);
		}
	}
	else {
		if ((((nTrapType == 3) || (nTrapType == 4)) || (nTrapType == 5))) {
			int nUnused;
			int nDamage;
			effect efDamage;
			if ((nTrapType == 3)) {
				nDamage = 18;
				nDC = 15;
			}
			if ((nTrapType == 4)) {
				nDamage = 30;
				nDC = 20;
			}
			if ((nTrapType == 5)) {
				nDamage = 54;
				nDC = 25;
			}
			oShapeObject = GetFirstObjectInShape(4, 3.3, lLocation, 1, 1, [0.0,0.0,0.0]);
			while (GetIsObjectValid(oShapeObject)) {
				if ((!GetIsNeutral(oShapeObject, OBJECT_SELF))) {
					nDamage = GetReflexAdjustedDamage(nDamage, oShapeObject, nDC, 0, OBJECT_SELF);
					efDamage = EffectDamage(nDamage, 2, 0);
					ApplyEffectToObject(0, efDamage, oShapeObject, 0.0);
				}
				oShapeObject = GetNextObjectInShape(4, 3.3, lLocation, 1, 1, [0.0,0.0,0.0]);
			}
		}
		else {
			if ((((nTrapType == 6) || (nTrapType == 7)) || (nTrapType == 8))) {
				ApplyEffectAtLocation(0, EffectVisualEffect(1044, 0), GetLocation(OBJECT_SELF), 0.0);
				int nUnused;
				int nDamage;
				effect efDamage;
				if ((nTrapType == 6)) {
					nDamage = 24;
					nDC = 15;
				}
				if ((nTrapType == 7)) {
					nDamage = 42;
					nDC = 20;
				}
				if ((nTrapType == 8)) {
					nDamage = 72;
					nDC = 25;
				}
				oShapeObject = GetFirstObjectInShape(4, 3.3, lLocation, 1, 1, [0.0,0.0,0.0]);
				while (GetIsObjectValid(oShapeObject)) {
					if ((!GetIsNeutral(oShapeObject, OBJECT_SELF))) {
						nDamage = GetReflexAdjustedDamage(nDamage, oShapeObject, nDC, 0, OBJECT_SELF);
						efDamage = EffectDamage(nDamage, 4096, 0);
						ApplyEffectToObject(0, efDamage, oShapeObject, 0.0);
					}
					oShapeObject = GetNextObjectInShape(4, 3.3, lLocation, 1, 1, [0.0,0.0,0.0]);
				}
			}
			else {
				if ((((nTrapType == 9) || 10) || 11)) {
					effect efPoison;
					if ((nTrapType == 9)) {
						efPoison = EffectPoison(3);
					}
					if ((nTrapType == 10)) {
						efPoison = EffectPoison(4);
					}
					if ((nTrapType == 11)) {
						efPoison = EffectPoison(5);
					}
					oShapeObject = GetFirstObjectInShape(4, 3.3, lLocation, 1, 1, [0.0,0.0,0.0]);
					while (GetIsObjectValid(oShapeObject)) {
						if (((GetRacialType(oShapeObject) != 5) && (!GetIsNeutral(oShapeObject, OBJECT_SELF)))) {
							if ((!GetIsPoisoned(oShapeObject))) {
								ApplyEffectToObject(2, efPoison, oShapeObject, 0.0);
							}
						}
						oShapeObject = GetNextObjectInShape(4, 3.3, lLocation, 1, 1, [0.0,0.0,0.0]);
					}
				}
			}
		}
	}
}
