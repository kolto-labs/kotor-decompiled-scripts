#include "k_inc_ai_old"
#include "k_inc_utility"
#include "k_inc_grenade"
#include "k_inc_fab"

void main() {
	int nUser = GetUserDefinedEventNumber();

	if (nUser == 1001) { // HEARTBEAT
		if (GetLocalBoolean(OBJECT_SELF, 50)) {
			location lTarget = FAB_Behind(GetFirstPC());
			ActionMoveToLocation(lTarget, FALSE);
			GN_OldRunHealerAIRoutine(OBJECT_INVALID);
		}
	}
	else if (nUser == 1002) { // PERCEIVE
	}
	else if (nUser == 1003) { // END OF COMBAT
	}
	else if (nUser == 1004) { // ON DIALOGUE
	}
	else if (nUser == 1005) { // ATTACKED
	}
	else if (nUser == 1006) { // DAMAGED
	}
	else if (nUser == 1007) { // DEATH
		int nDamage = 10;
		int nSaveDC = 15;
		int nTargetDC = 0;
		location lOrigin = GetLocation(OBJECT_SELF);
		float fFacing = GetFacing(OBJECT_SELF);
		vector vExplosion = GetPositionFromLocation(lOrigin);
		vExplosion.z = vExplosion.z + 2.0;
		location lExplosion = Location(vExplosion, fFacing);
		object oTarget = GetFirstObjectInShape(SHAPE_SPHERE, 4.0, lOrigin, FALSE, 65);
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
	else if (nUser == 1008) { // DISTURBED
	}
	else if (nUser == 1009) { // BLOCKED
	}
	else if (nUser == 1010) { // SPELL CAST AT
	}
	else if (nUser == 1011) { // DIALOGUE END
	}
	else if (nUser == HOSTILE_RETREAT) {
		UT_ReturnToBase("wp_homebase");
	}
}
