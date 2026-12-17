#include "k_inc_kor39"

void main() {
	int nMiddlePillar = GetMiddlePillar();
	int nLeftPillar = GetLeftPillar();
	SetLeftPillar((nLeftPillar - 1));
	SetMiddlePillar((nMiddlePillar + 1));
	ActionPauseConversation();
	object oK39_plc_pillar1 = GetObjectByTag("k39_plc_pillar1", 0);
	object oK39_plc_pillar = GetObjectByTag("k39_plc_pillar", 0);
	object oK39_plc_pillar2 = GetObjectByTag("k39_plc_pillar2", 0);
	effect efBeam = EffectBeam(2037, oK39_plc_pillar1, 0, 0);
	ApplyEffectToObject(1, efBeam, oK39_plc_pillar, 1.0);
	ActionWait(1.0);
	object oK39_plc_top1 = GetObjectByTag("k39_plc_top1", 0);
	object oK39_plc_top2 = GetObjectByTag("k39_plc_top2", 0);
	PlayPillarTransfer(oK39_plc_top1, oK39_plc_top2);
	ActionResumeConversation();
}
