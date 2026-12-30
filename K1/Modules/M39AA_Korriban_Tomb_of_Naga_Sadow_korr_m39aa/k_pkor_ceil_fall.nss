#include "k_inc_kor39"

void main() {
	object oKor39_wallclose1 = GetObjectByTag("kor39_wallclose1", 0);
	object oK39_plc_pillar1 = GetObjectByTag("k39_plc_pillar1", 0);
	object oK39_plc_pillar2 = GetObjectByTag("k39_plc_pillar2", 0);
	object oK39_plc_pillar = GetObjectByTag("k39_plc_pillar", 0);
	SetPlotFlag(oK39_plc_pillar1, 0);
	SetPlotFlag(oK39_plc_pillar2, 0);
	SetPlotFlag(oK39_plc_pillar, 0);
	effect efDeath = EffectDeath(0, 1);
	ActionPauseConversation();
	ApplyEffectToObject(0, efDeath, oK39_plc_pillar1, 0.0);
	ApplyEffectToObject(0, efDeath, oK39_plc_pillar2, 0.0);
	ApplyEffectToObject(0, efDeath, oK39_plc_pillar, 0.0);
	LowerPillars();
	PlayRumblePattern(12);
	AssignCommand(oKor39_wallclose1, ActionPlayAnimation(201, 0.1, 0.0));
	object oK39_snd_ceiling = GetObjectByTag("k39_snd_ceiling", 0);
	SoundObjectPlay(oK39_snd_ceiling);
	ActionWait(3.0);
	SetGlobalFadeOut(3.0, 6.0, 0.0, 0.0, 0.0);
	ActionResumeConversation();
}
