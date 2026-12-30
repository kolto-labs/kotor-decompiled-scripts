#include "k_inc_kor39"

void main() {
	int int1 = GetRightPillar();
	int int3 = GetMiddlePillar();
	SetMiddlePillar((int3 - 13));
	SetRightPillar((int1 + 13));
	ActionPauseConversation();
	object oK39_plc_pillar1 = GetObjectByTag("k39_plc_pillar1", 0);
	object oK39_plc_pillar = GetObjectByTag("k39_plc_pillar", 0);
	object oK39_plc_pillar2 = GetObjectByTag("k39_plc_pillar2", 0);
	effect efBeam = EffectBeam(2037, oK39_plc_pillar, 0, 0);
	ApplyEffectToObject(1, efBeam, oK39_plc_pillar2, 1.0);
	ActionWait(1.0);
	object oK39_plc_base2 = GetObjectByTag("k39_plc_base2", 0);
	object oK39_plc_base3 = GetObjectByTag("k39_plc_base3", 0);
	PlayPillarTransfer(oK39_plc_base2, oK39_plc_base3);
	ActionResumeConversation();
}
