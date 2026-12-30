#include "k_inc_debug"
#include "k_inc_utility"
#include "k_inc_generic"

void sub2(string stringParam1, float floatParam2, int intParam3);

void sub2(string stringParam1, float floatParam2, int intParam3) {
	object oTarget = GetObjectByTag(stringParam1, 0);
	if (GetIsObjectValid(oTarget)) {
		effect efVisual = EffectVisualEffect(3011, 0);
		effect effect3 = EffectVisualEffect(1021, 0);
		effect efBeam = EffectBeam(2038, oTarget, 1, 0);
		effect efDeath;
		object oNearest = GetNearestObject(1, oTarget, 1);
		int int2 = 1;
		int int3 = 1000;
		float float1 = 0.3;
		AssignCommand(oTarget, ActionPlayAnimation(202, 1.0, 0.0));
		DelayCommand(0.3, ApplyEffectAtLocation(0, efVisual, GetLocation(oTarget), 0.0));
		while (GetIsObjectValid(oNearest) && (GetDistanceBetween(oNearest, oTarget) <= floatParam2)) {
			if ((intParam3 == 1) || GetIsEnemy(oNearest, GetFirstPC())) {
				efDeath = EffectDamage(int3, 8, 0);
				DelayCommand(float1, ApplyEffectToObject(0, efDeath, oNearest, 0.0));
				efDeath = EffectDeath(0, 1);
				DelayCommand((float1 + 0.1), ApplyEffectToObject(0, efDeath, oNearest, 0.0));
				DelayCommand(float1, ApplyEffectToObject(1, efBeam, oNearest, 1.0));
				DelayCommand(float1, ApplyEffectToObject(0, effect3, oNearest, 1.0));
				float1 = (float1 + 0.17);
			}
			(int2++);
			oNearest = GetNearestObject(1, oTarget, int2);
		}
		ApplyEffectToObject(0, EffectVisualEffect(1008, 0), oTarget, 0.0);
	}
}

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsObjectValid(oEntering) == TRUE) {
		Db_PostString("object valid", 5, 5, 5.0);
	}
	AssignCommand(GetObjectByTag("bb6", 0), ApplyEffectToObject(0, EffectForcePushed(), oEntering, 0.0));
	sub2("unk41_dpillar5", 10.0, 1);
	sub2("unk41_dpillar6", 10.0, 1);
}
