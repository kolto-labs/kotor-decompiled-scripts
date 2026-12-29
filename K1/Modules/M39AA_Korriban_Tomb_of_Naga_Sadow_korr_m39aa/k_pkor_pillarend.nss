#include "k_inc_utility"

// Globals

	float floatGLOB_1 = 51.870598;
	float floatGLOB_2 = 161.5981;
	float floatGLOB_3 = 15.0;
	float floatGLOB_4 = 51.9771;
	float floatGLOB_5 = 164.281;
	float floatGLOB_6 = 15.0;
	float floatGLOB_7 = 52.215;
	float floatGLOB_8 = 167.57932;
	float floatGLOB_9 = 15.0;
	float floatGLOB_10 = 0.0;
	int intGLOB_28 = 201;
	int intGLOB_29 = 200;

void sub1();

void sub1() {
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
	AssignCommand(oK39_plc_base2, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_base3, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_lower2, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_lower3, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_upper2, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_upper3, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_top2, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_top3, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_base1, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_lower1, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_upper1, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	AssignCommand(oK39_plc_top1, ActionPlayAnimation(intGLOB_28, 1.0, 0.0));
	SoundObjectPlay(oK39_snd_pilldown);
}

void main() {
	SetGlobalBoolean("KOR_PILLAR_END", 1);
	sub1();
}
