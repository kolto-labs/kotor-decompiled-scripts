#include "k_inc_utility"

void main() {
	object oDavik082 = GetObjectByTag("davik082", 0);
	UT_SetPlotBooleanFlag(oDavik082, SW_PLOT_BOOLEAN_01, 1);
	ActionPauseConversation();
	ApplyEffectToObject(0, EffectVisualEffect(3003, 0), oDavik082, 0.0);
	ApplyEffectToObject(0, EffectDeath(0, 1), oDavik082, 0.0);
	ActionWait(1.0);
	ActionResumeConversation();
}
