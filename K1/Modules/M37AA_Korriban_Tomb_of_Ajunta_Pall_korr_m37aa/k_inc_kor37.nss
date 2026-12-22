#include "k_inc_utility"

int KOR_DROID_ANIMATION = ANIMATION_LOOPING_PAUSE3;

void SoundPlay() {
	object oSnd = GetObjectByTag("k37_snd_unsheath", 0);
	SoundObjectPlay(oSnd);
}

void SetSwordState(int nState) {
	SetGlobalNumber("KOR_SHAARDAN_SWORD", nState);
}

void SetShaardanFlag(int nState) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, nState);
}

int GetShaardanFlag() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}
