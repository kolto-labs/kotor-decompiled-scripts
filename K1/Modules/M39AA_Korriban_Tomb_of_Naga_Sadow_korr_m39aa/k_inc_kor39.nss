// Reconstructed from the shared globals and helpers in korr_m39aa. Names are inferred.
#include "k_inc_utility"

float fPillarLeftX = 51.870598;
float fPillarLeftY = 161.5981;
float fPillarLeftZ = 15.0;
float fPillarMiddleX = 51.9771;
float fPillarMiddleY = 164.281;
float fPillarMiddleZ = 15.0;
float fPillarRightX = 52.215;
float fPillarRightY = 167.57932;
float fPillarRightZ = 15.0;
float fPillarFacing = 0.0;
int PILLAR_ANIM_OUT = ANIMATION_PLACEABLE_DEACTIVATE;
int PILLAR_ANIM_IN = ANIMATION_PLACEABLE_ACTIVATE;

int GetLeftPillar() {
	return GetGlobalNumber("KOR_PILLARL");
}

int GetMiddlePillar() {
	return GetGlobalNumber("KOR_PILLARM");
}

int GetPillarUsed() {
	return GetGlobalBoolean("KOR_PILLAR_USE");
}

int GetRightPillar() {
	return GetGlobalNumber("KOR_PILLARR");
}

void LowerPillars() {
	object oK39_plc_base1 = GetObjectByTag("k39_plc_base1", 0);
	object oK39_plc_base2 = GetObjectByTag("k39_plc_base2", 0);
	object oK39_plc_base3 = GetObjectByTag("k39_plc_base3", 0);
	object oK39_plc_lower1 = GetObjectByTag("k39_plc_lower1", 0);
	object oK39_plc_lower2 = GetObjectByTag("k39_plc_lower2", 0);
	object oK39_plc_lower3 = GetObjectByTag("k39_plc_lower3", 0);
	object oK39_plc_upper1 = GetObjectByTag("k39_plc_upper1", 0);
	object oK39_plc_upper2 = GetObjectByTag("k39_plc_upper2", 0);
	object oK39_plc_upper3 = GetObjectByTag("k39_plc_upper3", 0);
	object oK39_plc_top1 = GetObjectByTag("k39_plc_top1", 0);
	object oK39_plc_top2 = GetObjectByTag("k39_plc_top2", 0);
	object oK39_plc_top3 = GetObjectByTag("k39_plc_top3", 0);
	object oK39_snd_pilldown = GetObjectByTag("k39_snd_pilldown", 0);
	AssignCommand(oK39_plc_base2, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_base3, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_lower2, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_lower3, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_upper2, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_upper3, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_top2, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_top3, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_base1, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_lower1, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_upper1, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_top1, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	SoundObjectPlay(oK39_snd_pilldown);
}

void PlayPillarTransfer(object oSource, object oDestination) {
	DelayCommand(0.1, AssignCommand(oSource, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0)));
	DelayCommand(0.2, AssignCommand(oDestination, ActionPlayAnimation(PILLAR_ANIM_IN, 1.0, 0.0)));
	{
		object oTransferSound = GetObjectByTag("k39_snd_pillxfer", 0);
		SoundObjectPlay(oTransferSound);
	}
}

void ResetPillars() {
	object oK39_plc_base1 = GetObjectByTag("k39_plc_base1", 0);
	object oK39_plc_base2 = GetObjectByTag("k39_plc_base2", 0);
	object oK39_plc_base3 = GetObjectByTag("k39_plc_base3", 0);
	object oK39_plc_lower1 = GetObjectByTag("k39_plc_lower1", 0);
	object oK39_plc_lower2 = GetObjectByTag("k39_plc_lower2", 0);
	object oK39_plc_lower3 = GetObjectByTag("k39_plc_lower3", 0);
	object oK39_plc_upper1 = GetObjectByTag("k39_plc_upper1", 0);
	object oK39_plc_upper2 = GetObjectByTag("k39_plc_upper2", 0);
	object oK39_plc_upper3 = GetObjectByTag("k39_plc_upper3", 0);
	object oK39_plc_top1 = GetObjectByTag("k39_plc_top1", 0);
	object oK39_plc_top2 = GetObjectByTag("k39_plc_top2", 0);
	object oK39_plc_top3 = GetObjectByTag("k39_plc_top3", 0);
	AssignCommand(oK39_plc_base2, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_base3, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_lower2, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_lower3, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_upper2, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_upper3, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_top2, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_top3, ActionPlayAnimation(PILLAR_ANIM_OUT, 1.0, 0.0));
	AssignCommand(oK39_plc_base1, ActionPlayAnimation(PILLAR_ANIM_IN, 1.0, 0.0));
	AssignCommand(oK39_plc_lower1, ActionPlayAnimation(PILLAR_ANIM_IN, 1.0, 0.0));
	AssignCommand(oK39_plc_upper1, ActionPlayAnimation(PILLAR_ANIM_IN, 1.0, 0.0));
	AssignCommand(oK39_plc_top1, ActionPlayAnimation(PILLAR_ANIM_IN, 1.0, 0.0));
}

void SetLeftPillar(int nValue) {
	SetGlobalNumber("KOR_PILLARL", nValue);
}

void SetMiddlePillar(int nValue) {
	SetGlobalNumber("KOR_PILLARM", nValue);
}

void SetPillarStarted(int nValue) {
	SetGlobalBoolean("KOR_PILLAR_START", nValue);
}

void SetPillarUsed(int nValue) {
	SetGlobalBoolean("KOR_PILLAR_USE", nValue);
}

void SetRightPillar(int nValue) {
	SetGlobalNumber("KOR_PILLARR", nValue);
}

void SetFlag(int nState) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, nState);
}

int GetFlag() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void SetSithHostile(int nState) {
	SetGlobalNumber("KOR39_SITH_HOSTILE", nState);
}

int GetSithHostile() {
	return GetGlobalNumber("KOR39_SITH_HOSTILE");
}
