#include "k_inc_kor35"

void main() {

	Patrol();

	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, FALSE);

	object oShaardan = GetObjectByTag("kor35_shaardan", 0);
	ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oShaardan);

	object oArea = GetArea(OBJECT_SELF);
	MusicBattleStop(oArea);

	DelayCommand(0.1, MusicBackgroundPlay(oArea));
}
