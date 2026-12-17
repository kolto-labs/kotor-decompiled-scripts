#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_hawk"

void main() {
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	SetFadeUntilScript();
	AurPostString("Red Eclipse Leader dead.", 5, 15, 10.0);
	SetGlobalNumber("301NAR_Red_Eclipse_At", 2);
	StopCombat();
	ClearEnemies();
	AddJournalQuestEntry("LandingRights", 90, 0);
	SignalEvent(GetArea(GetFirstPC()), EventUserDefined(1));
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
}
