#include "k_inc_kor39"

void main() {
	int nMiddlePillar = GetMiddlePillar();
	int nLeftPillar = GetLeftPillar();
	SetLeftPillar((nLeftPillar - 7));
	SetMiddlePillar((nMiddlePillar + 7));
	ActionPauseConversation();
	object oK39_plc_pillar1 = GetObjectByTag("k39_plc_pillar1", 0);
	object oK39_plc_pillar = GetObjectByTag("k39_plc_pillar", 0);
	object oK39_plc_pillar2 = GetObjectByTag("k39_plc_pillar2", 0);
	effect efBeam = EffectBeam(2037, oK39_plc_pillar1, 0, 0);
	ApplyEffectToObject(1, efBeam, oK39_plc_pillar, 1.0);
	ActionWait(1.0);
	object oK39_plc_lower1 = GetObjectByTag("k39_plc_lower1", 0);
	object oK39_plc_lower2 = GetObjectByTag("k39_plc_lower2", 0);
	PlayPillarTransfer(oK39_plc_lower1, oK39_plc_lower2);
	ActionResumeConversation();
}
