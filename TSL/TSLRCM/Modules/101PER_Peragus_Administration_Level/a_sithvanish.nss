void main() {
	if (GetGlobalNumber("101PER_Sion_Arrives") == 1) {
		object oSithspawn = GetObjectByTag("sithspawn", 0);
		effect efVisual = EffectVisualEffect(8001, 0);
		object oSithassassin = GetObjectByTag("sithassassin", 0);
		object oTarget = GetObjectByTag("sithassassin", 1);
		object oWP_sithass1_move = GetObjectByTag("WP_sithass1_move", 0);
		object oWP_sithass2_move = GetObjectByTag("WP_sithass2_move", 0);
		AssignCommand(oSithassassin, ActionMoveToObject(oWP_sithass1_move, 0, 1.0));
		AssignCommand(oTarget, ActionMoveToObject(oWP_sithass2_move, 0, 1.0));
		object oBeltItem = GetItemInSlot(10, oSithassassin);
		object object13 = GetItemInSlot(10, oTarget);
		DelayCommand(0.5, ApplyEffectToObject(1, efVisual, oSithassassin, 2.0));
		DelayCommand(0.5, ApplyEffectToObject(1, efVisual, oTarget, 2.0));
		DelayCommand(1.0, AssignCommand(oSithassassin, ActionUseSkill(2, oSithassassin, 0, oBeltItem)));
		DelayCommand(1.0, AssignCommand(oTarget, ActionUseSkill(2, oTarget, 0, object13)));
		DelayCommand(4.0, DestroyObject(oSithassassin, 0.0, 1, 0.0, 0));
		DelayCommand(4.0, DestroyObject(oTarget, 0.0, 1, 0.0, 0));
	}
}
