#include "k_inc_kor39"

void main() {
	int nMiddlePillar = GetMiddlePillar();
	int nRightPillar = GetRightPillar();
	SetMiddlePillar((nMiddlePillar + 3));
	SetRightPillar((nRightPillar - 3));
	ActionPauseConversation();
	object oK39_plc_pillar1 = GetObjectByTag("k39_plc_pillar1", 0);
	object oK39_plc_pillar = GetObjectByTag("k39_plc_pillar", 0);
	object oK39_plc_pillar2 = GetObjectByTag("k39_plc_pillar2", 0);
	effect efBeam = EffectBeam(2037, oK39_plc_pillar2, 0, 0);
	ApplyEffectToObject(1, efBeam, oK39_plc_pillar, 1.0);
	ActionWait(1.0);
	object oK39_plc_upper3 = GetObjectByTag("k39_plc_upper3", 0);
	object oK39_plc_upper2 = GetObjectByTag("k39_plc_upper2", 0);
	PlayPillarTransfer(oK39_plc_upper3, oK39_plc_upper2);
	ActionResumeConversation();
}
