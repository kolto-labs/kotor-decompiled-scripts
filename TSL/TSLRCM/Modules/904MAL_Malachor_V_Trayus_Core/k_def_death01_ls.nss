#include "k_inc_switch"

void main() {
	IncrementGlobalNumber("904MAL_Lightsaber", 1);
	object oKreia = GetObjectByTag("kreia", 0);
	if ((GetGlobalNumber("904MAL_Lightsaber") == 3)) {
		AssignCommand(oKreia, ClearAllEffects());
		AssignCommand(oKreia, ClearAllActions());
		AssignCommand(oKreia, SurrenderToEnemies());
		CancelCombat(oKreia);
		AssignCommand(GetFirstPC(), ClearAllActions());
		AssignCommand(GetFirstPC(), ClearAllEffects());
		if ((!GetLocalBoolean(OBJECT_SELF, 50))) {
			SetLocalBoolean(OBJECT_SELF, 50, 1);
			DelayCommand(0.1, ClearAllActions());
			AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("wp_kreia_player", 0), 1));
			DelayCommand(0.1, AssignCommand(oKreia, ActionJumpToObject(GetObjectByTag("sp_kreia", 0), 1)));
			DelayCommand(0.1, AssignCommand(oKreia, ChangeToStandardFaction(OBJECT_SELF, 5)));
			DelayCommand(0.2, AssignCommand(oKreia, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
			AssignCommand(oKreia, SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0));
			AssignCommand(oKreia, DelayCommand(0.8, SetGlobalFadeIn(0.1, 2.0, 0.0, 0.0, 0.0)));
		}
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
