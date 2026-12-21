#include "k_inc_ai_old"
#include "k_inc_utility"
#include "k_inc_grenade"

void ExplodeProtocolDroid()
{
	int nDamage = 1000;
	int nSaveDC = 15;
	int nTargetDC = 0;
	location lOrigin = GetLocation(OBJECT_SELF);
	float fFacing = GetFacing(OBJECT_SELF);
	vector vExplosion;
	vExplosion = GetPositionFromLocation(lOrigin);
	location lExplosion = Location(vExplosion, fFacing);
	object oTarget = GetFirstObjectInArea(OBJECT_INVALID, TRUE);
	while (GetIsObjectValid(oTarget) && nDamage > 0) {
		{
			int nFaction = GetStandardFaction(oTarget);
			if (oTarget != OBJECT_SELF && nFaction != STANDARD_FACTION_NEUTRAL) {
				nTargetDC = nSaveDC;
				nTargetDC = nTargetDC - GR_GetGrenadeDC(oTarget);
				if (!ReflexSave(oTarget, nTargetDC, SAVING_THROW_TYPE_NONE, OBJECT_SELF)) {
					ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDamage(nDamage, DAMAGE_TYPE_PIERCING), oTarget);
				}
				else {
					int nSavedDamage;
					if (GetHasFeat(FEAT_EVASION, oTarget)) {
						nSavedDamage = 0;
					}
					else {
						nSavedDamage = nDamage / 2;
					}
					ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDamage(nSavedDamage, DAMAGE_TYPE_PIERCING), oTarget);
				}
			}
			oTarget = GetNextObjectInShape(SHAPE_SPHERE, 4.0, lOrigin, FALSE, 65);
		}
	}
	ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_GRENADE_FRAGMENTATION), lExplosion);
	ClearAllActions();
	DelayCommand(0.1, DestroyObject(OBJECT_SELF, 0.0, TRUE, 0.0, FALSE));
}

void ShockNearbyTargets(string sTarget, float fRadius, int bAffectAll) {
	object oTarget = GetObjectByTag(sTarget, 0);
	if (GetIsObjectValid(oTarget)) {
		effect efVisual = EffectVisualEffect(3011, 0);
		effect eImpact = EffectVisualEffect(1021, 0);
		effect efBeam = EffectBeam(2038, oTarget, 1, 0);
		effect efDamage;
		object oNearest = GetNearestObject(1, oTarget, 1);
		int nTarget = 1;
		int nDamage = 1000;
		float fDelay = 0.3;
		AssignCommand(oTarget, ActionPlayAnimation(202, 1.0, 0.0));
		DelayCommand(0.3, ApplyEffectAtLocation(0, efVisual, GetLocation(oTarget), 0.0));
		while (GetIsObjectValid(oNearest) && GetDistanceBetween(oNearest, oTarget) <= fRadius) {
			if (bAffectAll == 1 || GetIsEnemy(oNearest, GetFirstPC())) {
				efDamage = EffectDamage(nDamage, 128, 0);
				DelayCommand(fDelay, ApplyEffectToObject(0, efDamage, oNearest, 0.0));
				DelayCommand(fDelay, ApplyEffectToObject(1, efBeam, oNearest, 1.0));
				DelayCommand(fDelay, ApplyEffectToObject(0, eImpact, oNearest, 1.0));
				fDelay = fDelay + 0.17;
			}
			nTarget++;
			oNearest = GetNearestObject(1, oTarget, nTarget);
		}
		ApplyEffectToObject(0, EffectVisualEffect(1008, 0), oTarget, 0.0);
	}
}

void main()
{
	int nEvent = GetUserDefinedEventNumber();
	if (nEvent == 1001) {}
	else if (nEvent == 1002) {}
	else if (nEvent == 1003) {}
	else if (nEvent == 1004)
		AurPostString("ON DIALOGUE", 5, 6, 1.0);
	else if (nEvent == 1005) {}
	else if (nEvent == 1006)
	{
		AurPostString("bma - user damaged", 8, 7, 2.0);
		ExplodeProtocolDroid();
	}
	else if (nEvent == 1007)
	{
		AurPostString("bma - user death", 8, 8, 2.0);
		ExplodeProtocolDroid();
		ActionDoCommand(ShockNearbyTargets(GetTag(OBJECT_SELF), 5.0, TRUE));
		DestroyObject(OBJECT_SELF);
	}
	else if (nEvent == 1008) {}
	else if (nEvent == 1009) {}
	else if (nEvent == 1010) {}
	else if (nEvent == 1011)
	{
		AurPostString("DIALOGUE END", 5, 7, 1.0);
		if (GetLocalNumber(OBJECT_SELF, 27) == 0)
			GN_ResetDroidDeactivationState(OBJECT_SELF);
		else if (GetLocalNumber(OBJECT_SELF, 27) == 2)
		{
			ClearAllActions();
			ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_FRIENDLY_1);
			GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, FALSE);
			GN_WalkWayPoints();
			GN_OldDetermineCombatRound(OBJECT_INVALID);
		}
	}
	else if (nEvent == HOSTILE_RETREAT)
		UT_ReturnToBase("wp_homebase");
}
