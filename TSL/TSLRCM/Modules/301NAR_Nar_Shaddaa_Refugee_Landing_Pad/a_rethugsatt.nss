void main() {
	object oREThug2 = GetObjectByTag("REThug2", 0);
	object oTarget = GetObjectByTag("REThug2", 1);
	object oREThug3 = GetObjectByTag("REThug3", 0);
	object oTarget2 = GetObjectByTag("REThug3", 1);
	if (GetIsObjectValid(oREThug2)) {
		DelayCommand(0.2, ChangeToStandardFaction(oREThug2, 1));
		DelayCommand(0.2, AssignCommand(oREThug2, ActionAttack(GetFirstPC(), 0)));
	}
	if (GetIsObjectValid(oTarget)) {
		DelayCommand(0.2, ChangeToStandardFaction(oTarget, 1));
		DelayCommand(0.2, AssignCommand(oTarget, ActionAttack(GetFirstPC(), 0)));
	}
	if (GetIsObjectValid(oREThug3)) {
		DelayCommand(0.2, ChangeToStandardFaction(oREThug3, 1));
		DelayCommand(0.2, AssignCommand(oREThug3, ActionAttack(GetFirstPC(), 0)));
	}
	if (GetIsObjectValid(oTarget2)) {
		DelayCommand(0.2, ChangeToStandardFaction(oTarget2, 1));
		DelayCommand(0.2, AssignCommand(oTarget2, ActionAttack(GetFirstPC(), 0)));
	}
}
