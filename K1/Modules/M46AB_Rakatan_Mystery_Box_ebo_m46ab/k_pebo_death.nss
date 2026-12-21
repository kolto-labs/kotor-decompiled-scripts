#include "k_inc_util_old"

void main() {
	object oPC = GetFirstPC();
	object oPrisoner = GetNearestObjectByTag("prisoner", OBJECT_SELF, 1);
	location lPrisoner = GetLocation(oPrisoner);
	UT_ActionPauseConversation(8.0);
	AssignCommand(oPrisoner, SetFacingPoint(GetPosition(oPC)));
	AssignCommand(oPrisoner, PlayAnimation(4, 1.0, 3.0));
	DelayCommand(2.3, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, EffectBeam(VFX_BEAM_COLD_RAY, oPrisoner, BODY_NODE_CHEST, FALSE), oPC, 1.2));
	DelayCommand(3.0, AssignCommand(oPC, PlayAnimation(18, 1.0, 9.0)));
	DelayCommand(2.8, ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_GRENADE_ION), lPrisoner, 0.0));
	DelayCommand(1.2, DestroyObject(oPrisoner, 0.0, 0, 0.0));
	DelayCommand(3.0, ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_PRO_DROID_DISABLE), oPC, 0.0));
	DelayCommand(2.9, ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_PRO_FORCE_AURA), oPC, 0.0));
	DelayCommand(5.0, SetDialogPlaceableCamera(20));
	DelayCommand(6.0, SetDialogPlaceableCamera(21));
	if ((GetGender(oPC) == GENDER_FEMALE)) {
		DelayCommand(6.6, PlaySound("as_pl_hscream_04"));
	}
	else {
		DelayCommand(6.6, PlaySound("as_pl_hscream_05"));
	}
	DelayCommand(8.0, EndGame());
}
