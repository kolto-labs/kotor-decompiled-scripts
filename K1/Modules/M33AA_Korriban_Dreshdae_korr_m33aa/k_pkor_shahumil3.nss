#include "k_inc_debug"

void main() {
	object oK33_shastudent3 = GetObjectByTag("k33_shastudent3", 0);
	ActionPauseConversation();
	Db_PostString("Third guy", 10, 10, 5.0);
	ActionCastFakeSpellAtObject(30, oK33_shastudent3, 0);
	effect effect1 = EffectHorrified();
	ApplyEffectToObject(1, effect1, oK33_shastudent3, 0.5);
	ActionResumeConversation();
}
