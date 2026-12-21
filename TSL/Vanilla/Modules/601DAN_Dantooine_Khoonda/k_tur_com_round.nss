#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_COMBAT_ROUND_END);
	if (GetLocalBoolean(OBJECT_SELF, 40)) {
		effect efDamage = EffectDamage(1000, 8, 0);
		ApplyEffectToObject(0, efDamage, OBJECT_SELF, 0.0);
	}
}
