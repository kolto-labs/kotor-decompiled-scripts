#include "k_inc_fab"

void main() {
	object oEntering = GetEnteringObject();
	if ((!GetIsPartyLeader(oEntering))) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 40)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 40, 1);
	string sTerminal = "xterm2";
	if ((GetTag(OBJECT_SELF) == "tr_boom_1")) {
		sTerminal = "xterm1";
	}
	float fRadius = 10.0;
	int bAffectAll = 1;
	object oTarget;
	object oTerminal = GetObjectByTag(sTerminal, 0);
	if (GetIsObjectValid(oTerminal)) {
		effect efVisual = EffectVisualEffect(3011, 0);
		effect eImpact = EffectVisualEffect(1021, 0);
		effect efBeam = EffectBeam(2038, oTerminal, 1, 0);
		effect efDamage;
		oTarget = GetNearestObject(1, oTerminal, 1);
		int nTarget = 1;
		int nDamage = 40;
		float fDelay = 0.3;
		AssignCommand(oTerminal, ActionPlayAnimation(202, 1.0, 0.0));
		DelayCommand(0.3, ApplyEffectAtLocation(0, efVisual, GetLocation(oTerminal), 0.0));
		while ((GetIsObjectValid(oTarget) && (GetDistanceBetween(oTarget, oTerminal) <= fRadius))) {
			if (((bAffectAll == 1) || GetIsEnemy(oTarget, GetFirstPC()))) {
				efDamage = EffectDamage(nDamage, 128, 0);
				DelayCommand(fDelay, ApplyEffectToObject(0, efDamage, oTarget, 0.0));
				DelayCommand(fDelay, ApplyEffectToObject(1, efBeam, oTarget, 1.0));
				DelayCommand(fDelay, ApplyEffectToObject(0, eImpact, oTarget, 1.0));
				fDelay = (fDelay + 0.17);
			}
			(nTarget++);
			oTarget = GetNearestObject(1, oTerminal, nTarget);
		}
		ApplyEffectToObject(0, EffectVisualEffect(1008, 0), oTerminal, 0.0);
	}
	int bPartyDefeated = TRUE;
	int nMember = 0;
	for (nMember = 0; nMember < 3; nMember++)
	{
		if (GetCurrentHitPoints(GetPartyMemberByIndex(nMember)) > 0)
			bPartyDefeated = FALSE;
	}
	if (!GetLocalBoolean(GetObjectByTag("tr_boom_1"), 50))
	{
		if (GetGlobalNumber("500OND_DarkSide_Iziz") == 1)
		{
			oTarget = GetObjectByTag("va_officer");
			SetLocalBoolean(oTarget, 54, TRUE);
			SetLocalBoolean(oTarget, 40, TRUE);
			AssignCommand(oTarget, ClearAllActions());
			AssignCommand(oTarget, ActionJumpToLocation(FAB_Behind(GetFirstPC(), 2.5)));
		}
		else
		{
			oTarget = GetObjectByTag("bostuco");
			SetLocalBoolean(oTarget, 54, TRUE);
			SetLocalBoolean(oTarget, 40, TRUE);
			AssignCommand(oTarget, ClearAllActions());
			AssignCommand(oTarget, ActionJumpToLocation(FAB_Behind(GetFirstPC(), 2.5)));
		}
		if (!bPartyDefeated)
			DelayCommand(0.5, AssignCommand(oTarget, ActionStartConversation(GetFirstPC())));
		SetLocalBoolean(GetObjectByTag("tr_boom_1"), 50, TRUE);
	}
}
