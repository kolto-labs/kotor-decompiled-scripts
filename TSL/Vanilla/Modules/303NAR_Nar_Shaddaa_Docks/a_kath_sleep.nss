void main() {
	object oKathVogga = GetObjectByTag("KathVogga", 0);
	object oTarget = GetObjectByTag("KathVogga", 1);
	AssignCommand(oKathVogga, ClearAllActions());
	AssignCommand(oTarget, ClearAllActions());
	DelayCommand(0.1, AssignCommand(oKathVogga, ActionPlayAnimation(22, 1.0, (-1.0))));
	DelayCommand(0.1, AssignCommand(oTarget, ActionPlayAnimation(22, 1.0, (-1.0))));
}
