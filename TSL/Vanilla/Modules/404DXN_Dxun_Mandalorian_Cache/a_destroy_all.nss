#include "k_inc_grenade"

void DetonateCacheDroid(object oDroid, int nDelay, int nDamage) {
	if ((!GetIsObjectValid(oDroid))) {
		return;
	}
	if ((nDelay > 0)) {
		DelayCommand(IntToFloat(nDelay), DetonateCacheDroid(oDroid, 0, nDamage));
		return;
	}
	{
		int nBaseDC = 15;
		int nReflexDC = 0;
		location lDroid = GetLocation(oDroid);
		float fFacing = GetFacing(oDroid);
		vector vExplosion = GetPositionFromLocation(lDroid);
		vExplosion.z = (vExplosion.z + 1.0);
		location lExplosion = Location(vExplosion, fFacing);
		object oTarget = GetFirstObjectInShape(4, 4.0, lDroid, 0, 65, [0.0,0.0,0.0]);
		while ((GetIsObjectValid(oTarget) && (nDamage > 0))) {
		{
			int nFaction = GetStandardFaction(oTarget);
			if (((oTarget != OBJECT_SELF) && (nFaction != 5))) {
			nReflexDC = nBaseDC;
			nReflexDC = (nReflexDC - GR_GetGrenadeDC(oTarget));
			if ((!ReflexSave(oTarget, nReflexDC, 0, OBJECT_SELF))) {
				ApplyEffectToObject(0, EffectDamage(nDamage, 2, 0), oTarget, 0.0);
			}
			else {
				int nDamageDealt = 0;
				if (GetHasFeat(FEAT_EVASION, oTarget)) {
					nDamageDealt = 0;
				}
				else {
					nDamageDealt = (nDamage / 2);
				}
				ApplyEffectToObject(0, EffectDamage(nDamageDealt, 2, 0), oTarget, 0.0);
			}
			}
			oTarget = GetNextObjectInShape(4, 4.0, lDroid, 0, 65, [0.0,0.0,0.0]);
		}
		}
		ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), lExplosion, 0.0);
		AssignCommand(oDroid, ClearAllActions());
		DestroyObject(oDroid, 0.0, 1, 0.0, 0);
	}
}

void main() {
	int nDelay = GetScriptParameter(1);
	int nDamage = GetScriptParameter(2);
	object oUtilityDroid = GetObjectByTag("utildroid_mk1", 0);
	int nDroid;
	AurPostString("Self destruct triggered: uh oh...", 5, 5, 5.0);
	DetonateCacheDroid(GetObjectByTag("utildroid_mk2", 0), (nDelay + 1), nDamage);
	DetonateCacheDroid(GetObjectByTag("utildroid_mk3", 0), nDelay, nDamage);
	while ((nDroid <= 17)) {
		DelayCommand((IntToFloat(nDroid) * 0.5), DetonateCacheDroid(oUtilityDroid, nDelay, nDamage));
		(nDroid++);
		oUtilityDroid = GetObjectByTag("utildroid_mk1", nDroid);
	}
}
