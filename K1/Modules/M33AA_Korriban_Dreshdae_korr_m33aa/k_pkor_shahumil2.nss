#include "k_inc_debug"

void main() {
	object oK33_shastudent2 = GetObjectByTag("k33_shastudent2", 0);
	ActionPauseConversation();
	ActionCastFakeSpellAtObject(30, oK33_shastudent2, 0);
	effect effect1 = EffectHorrified();
	ApplyEffectToObject(1, effect1, oK33_shastudent2, 0.5);
	Db_PostString("Second guy", 5, 5, 5.0);
	ActionResumeConversation();
}
