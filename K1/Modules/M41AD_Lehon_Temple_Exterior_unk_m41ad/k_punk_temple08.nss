#include "k_inc_utility"

void main() {
	object oUnk41_rakguide2 = GetObjectByTag("unk41_rakguide2", 0);
	object oUnk41_rakguide3 = GetObjectByTag("unk41_rakguide3", 0);
	object oUnk41_rakguide4 = GetObjectByTag("unk41_rakguide4", 0);
	object oUnk41_rakguide5 = GetObjectByTag("unk41_rakguide5", 0);
	object oInvis_ritual_target = GetObjectByTag("invis_ritual_target", 0);
	object oInvis_door_target = GetObjectByTag("invis_door_target", 0);
	UT_ActionPauseConversation(12.0);
	SetFacingPoint(GetPosition(oInvis_ritual_target));
	DelayCommand(0.3, PlayAnimation(4, 1.0, 15.0));
	DelayCommand(0.5, AssignCommand(oUnk41_rakguide2, PlayAnimation(4, 1.0, 15.0)));
	DelayCommand(0.8, AssignCommand(oUnk41_rakguide4, PlayAnimation(4, 1.0, 15.2)));
	DelayCommand(1.2, AssignCommand(oUnk41_rakguide5, PlayAnimation(4, 1.0, 15.0)));
	DelayCommand(1.5, AssignCommand(oUnk41_rakguide3, PlayAnimation(4, 1.0, 15.5)));
	DelayCommand(6.0, ApplyEffectToObject(1, EffectBeam(2051, OBJECT_SELF, 1, 0), oInvis_ritual_target, 9.0));
	DelayCommand(6.5, ApplyEffectToObject(1, EffectBeam(2051, oUnk41_rakguide2, 1, 0), oInvis_ritual_target, 9.0));
	DelayCommand(6.8, ApplyEffectToObject(1, EffectBeam(2051, oUnk41_rakguide4, 1, 0), oInvis_ritual_target, 9.0));
	DelayCommand(7.2, ApplyEffectToObject(1, EffectBeam(2051, oUnk41_rakguide5, 1, 0), oInvis_ritual_target, 8.0));
	DelayCommand(7.5, ApplyEffectToObject(1, EffectBeam(2051, oUnk41_rakguide3, 1, 0), oInvis_ritual_target, 8.0));
	DelayCommand(3.0, SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0));
	DelayCommand(5.5, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
	DelayCommand(5.0, SetDialogPlaceableCamera(16));
	DelayCommand(9.5, SetDialogPlaceableCamera(15));
	DelayCommand(11.0, ApplyEffectToObject(1, EffectBeam(2051, oInvis_ritual_target, 1, 0), oInvis_door_target, 2.5));
	DelayCommand(11.5, ClearAllActions());
}
