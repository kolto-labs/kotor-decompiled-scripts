#include "k_inc_kor39"

void main() {
	int nMiddlePillar = GetMiddlePillar();
	int nLeftPillar = GetLeftPillar();
	SetMiddlePillar((nMiddlePillar + 13));
	SetLeftPillar((nLeftPillar - 13));
	ActionPauseConversation();
	object oK39_plc_pillar1 = GetObjectByTag("k39_plc_pillar1", 0);
	object oK39_plc_pillar = GetObjectByTag("k39_plc_pillar", 0);
	effect efBeam = EffectBeam(2037, oK39_plc_pillar1, 0, 0);
	ApplyEffectToObject(1, efBeam, oK39_plc_pillar, 1.0);
	object oK39_plc_base1 = GetObjectByTag("k39_plc_base1", 0);
	object oK39_plc_base2 = GetObjectByTag("k39_plc_base2", 0);
	PlayPillarTransfer(oK39_plc_base1, oK39_plc_base2);
	ActionResumeConversation();
}
