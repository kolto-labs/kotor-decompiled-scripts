#include "k_inc_generic"
#include "k_inc_fakecombat"

// Prototypes
void sub4(object objectParam1);

void sub4(object objectParam1) {
	effect efVisual = EffectVisualEffect(3003, 0);
	ApplyEffectAtLocation(0, efVisual, GetLocation(objectParam1), 0.0);
}

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			ActionPauseConversation();
			{
				object oN_sithcmndo003 = CreateObject(1, "n_sithcmndo003", GetLocation(GetObjectByTag("sp_sith_shooter", 0)), 0);
				object oG_mandalor01 = GetObjectByTag("g_mandalor01", 0);
				FAI_EnableFakeMode(oG_mandalor01, 2);
				FAI_EnableFakeMode(oN_sithcmndo003, 4);
				DelayCommand(1.0, AssignCommand(oG_mandalor01, ActionMoveToObject(GetObjectByTag("wp_det_run", 0), 1, 1.0)));
				DelayCommand(2.0, AssignCommand(oN_sithcmndo003, ActionMoveToObject(GetObjectByTag("wp_sith_shooter", 0), 0, 1.0)));
				DelayCommand(4.0, FAI_PerformFakeAttack(oN_sithcmndo003, oG_mandalor01, 1));
				DelayCommand(4.5, sub4(GetObjectByTag("wp_boom2", 0)));
				DelayCommand(4.5, sub4(GetObjectByTag("wp_boom2", 1)));
				DelayCommand(5.5, sub4(GetObjectByTag("wp_boom2", 2)));
				DelayCommand(5.0, sub4(GetObjectByTag("wp_boom2", 1)));
				DelayCommand(5.0, ApplyEffectToObject(1, EffectVisualEffect(6002, 0), GetFirstPC(), 2.0));
				SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
				SetGlobalFadeIn(0.2, 2.0, 0.0, 0.0, 0.0);
				AurPostString("Setting Mandalore in Location", 5, 5, 5.0);
				object oMand = GetObjectByTag("Mand", 0);
				object object15;
				AssignCommand(oMand, ClearAllActions());
				object15 = GetObjectByTag((("wp_bomb" + IntToString(GetGlobalNumber("851NIH_BOMBSITE"))) + "_mand"), 0);
				AssignCommand(oMand, ActionJumpToObject(object15, 1));
				DelayCommand(6.0, ActionResumeConversation());
			}
			break;
		case 1:
			DelayCommand(1.0, DestroyObject(GetObjectByTag("g_mandalor01", 0), 0.0, 0, 0.0, 0));
			DelayCommand(1.0, DestroyObject(GetObjectByTag("SithCommandoCS2", 0), 0.0, 0, 0.0, 0));
			break;
		case 2:
			{
				object oComputerAlert = GetObjectByTag("ComputerAlert", 0);
				SoundObjectPlay(oComputerAlert);
			}
			break;
		case 3:
			AssignCommand(GetFirstPC(), ActionPlayAnimation(33, 1.0, 1.0));
			break;
	}
}
