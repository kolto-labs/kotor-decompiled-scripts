void main() {
	object oHidden_turret = GetObjectByTag("hidden_turret", 0);
	object oTarget = GetObjectByTag("hidden_turret", 1);
	AssignCommand(oHidden_turret, ClearAllActions());
	AssignCommand(oTarget, ClearAllActions());
	AssignCommand(oHidden_turret, ActionPlayAnimation(10334, 1.0, 0.0));
	AssignCommand(oHidden_turret, ActionPlayAnimation(10278, 1.0, 0.0));
	AssignCommand(oTarget, ActionPlayAnimation(10334, 1.0, 0.0));
	AssignCommand(oTarget, ActionPlayAnimation(10278, 1.0, 0.0));
}
