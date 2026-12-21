// Reconstructed earlier fake combat helpers from the Lower City gang scenes.
#include "k_inc_generic"

void DoFakeAttack(object oTarget, int bLethal) {
	if (bLethal) {
		SetMinOneHP(oTarget, 0);
		ApplyEffectToObject(0, EffectDamage((GetCurrentHitPoints(oTarget) - 1), 8, 0), oTarget, 0.0);
		CutsceneAttack(oTarget, 3, 1, 1000);
	}
	else {
		ApplyEffectToObject(1, EffectAssuredHit(), OBJECT_SELF, 3.0);
		ActionAttack(oTarget, 0);
	}
}

void FAI_PerformFakeAttack(object oAttacker, object oTarget, int bLethal) {
	if (((!GetIsObjectValid(oAttacker)) || (!GetIsObjectValid(oTarget)))) {
		return;
	}
	AssignCommand(oAttacker, ActionDoCommand(DoFakeAttack(oTarget, bLethal)));
}

void DoFakeTalent(object oTarget, talent tTalent, int bLethal) {
	if (bLethal) {
		SetMinOneHP(oTarget, 0);
		ApplyEffectToObject(0, EffectDamage((GetCurrentHitPoints(oTarget) - 1), 8, 0), oTarget, 0.0);
	}
	ApplyEffectToObject(1, EffectAssuredHit(), OBJECT_SELF, 3.0);
	ActionUseTalentOnObject(tTalent, oTarget);
}

void FAI_PerformFakeTalent(object oAttacker, object oTarget, talent tTalent, int bLethal) {
	if (((!GetIsObjectValid(oAttacker)) || (!GetIsObjectValid(oTarget)))) {
		return;
	}
	AssignCommand(oAttacker, ActionDoCommand(DoFakeTalent(oTarget, tTalent, bLethal)));
}

void FAI_DisableFakeMode(object oTarget, int iFaction) {
	if ((!GetIsObjectValid(oTarget))) {
		return;
	}
	SetCommandable(1, oTarget);
	SetLocalBoolean(oTarget, SW_FLAG_AI_OFF, 0);
	ChangeToStandardFaction(oTarget, iFaction);
	SetMinOneHP(oTarget, 0);
}
