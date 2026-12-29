#include "k_inc_utility"

void main() {
	if ((((GetGlobalBoolean("DAN_DEATH_DONE") == 1) && (GetGlobalBoolean("DAN_LIFE_DONE") == 1)) && (GetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO) == 0))) {
		object oDan15_guarda = GetObjectByTag("dan15_guarda", 0);
		object oDan15_guardb = GetObjectByTag("dan15_guardb", 0);
		effect efDamage = EffectDamage(1000, 8, 0);
		effect efVisual = EffectVisualEffect(1011, 0);
		ApplyEffectToObject(0, efDamage, oDan15_guarda, 0.0);
		ApplyEffectToObject(0, efDamage, oDan15_guardb, 0.0);
		object oMan15_door03 = GetObjectByTag("man15_door03", 0);
		SetLocked(oMan15_door03, 0);
		ApplyEffectToObject(0, efVisual, oMan15_door03, 0.0);
		DelayCommand(1.0, AssignCommand(oMan15_door03, ActionOpenDoor(oMan15_door03)));
		SetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO, 1);
	}
}
