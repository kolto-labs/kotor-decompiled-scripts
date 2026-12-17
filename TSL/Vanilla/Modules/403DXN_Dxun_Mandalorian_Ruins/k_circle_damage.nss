#include "k_inc_switch"

void main() {
	if (((GetGlobalNumber("403DXN_Sith_Attack") > 0) && (GetGlobalNumber("403DXN_Sith_Attack") < 5))) {
		ClearAllEffects();
		ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DAMAGE);
	}
	else {
		DelayCommand(1.0, ApplyEffectToObject(0, EffectHeal((GetMaxHitPoints(OBJECT_SELF) - GetCurrentHitPoints(OBJECT_SELF))), OBJECT_SELF, 0.0));
	}
}
