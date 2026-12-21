// Shared Royal Palace execution helpers recovered from two scene callers.

void PerformExecution(object oTarget, talent tAttack, int bLethal) {
	if (bLethal) {
		SetMinOneHP(oTarget, 0);
		ApplyEffectToObject(0, EffectDamage((GetCurrentHitPoints(oTarget) - 1), 8, 0), oTarget, 0.0);
	}
	ApplyEffectToObject(1, EffectAssuredHit(), OBJECT_SELF, 3.0);
	ActionUseTalentOnObject(tAttack, oTarget);
}

void QueueExecution(object oAttacker, object oTarget, talent tAttack, int bLethal) {
	if (((!GetIsObjectValid(oAttacker)) || (!GetIsObjectValid(oTarget)))) {
		return;
	}
	AssignCommand(oAttacker, ActionDoCommand(PerformExecution(oTarget, tAttack, bLethal)));
}
