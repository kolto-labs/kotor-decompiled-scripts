#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	ActionPauseConversation();
	SetGlobalFadeIn(0.0, 3.0, 0.0, 0.0, 0.0);
	AssignCommand(GetObjectByTag("unk41_blackrak4", 0), GN_DetermineCombatRound(OBJECT_INVALID));
	AssignCommand(GetObjectByTag("unk41_rancor2", 0), GN_DetermineCombatRound(OBJECT_INVALID));
	AssignCommand(GetObjectByTag("unk41_redrak2", 0), GN_DetermineCombatRound(OBJECT_INVALID));
	AssignCommand(GetObjectByTag("unk41_redrak3", 0), GN_DetermineCombatRound(OBJECT_INVALID));
	ActionWait(5.0);
	ActionResumeConversation();
}
