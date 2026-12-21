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

// Recovered from the tomb dialogue, statue and trigger callers.
int GetTombTalkedTo() {
	return UT_GetTalkedToBooleanFlag(OBJECT_SELF);
}

void SetTombTalkedTo(int bSpoken) {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, bSpoken);
}

int GetStatueSwordCorrect() {
	object oStatue = GetObjectByTag("k37_inv_statue", 0);
	return UT_GetPlotBooleanFlag(oStatue, SW_PLOT_BOOLEAN_01);
}

void SetStatueSwordCorrect(int bCorrect) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, bCorrect);
}

int GetStatueSwordReceived() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
}

void SetStatueSwordReceived(int bReceived) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, bReceived);
}

int GetTombTriggerFired() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void SetTombTriggerFired(int bFired) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, bFired);
}

void RevealSwordStatue() {
	object oStatue = GetObjectByTag("k37_statue", 0);
	object oWaypoint = GetObjectByTag("k37_way_statue", 0);
	location lStatue = GetLocation(oWaypoint);
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	DestroyObject(oStatue, 0.0, 1, 0.0);
	CreateObject(64, "k37_statuesword", lStatue, 0);
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
}

void SpawnTombCreature(int nObjectType, string sResRef, location lSpawn) {
	object oCreature = CreateObject(nObjectType, sResRef, lSpawn, 0);
}
