void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			{
				object oSithAssassin = GetObjectByTag("SithAssassin", 0);
				object oTarget = GetObjectByTag("SithAssassin", 1);
				DelayCommand(0.5, AssignCommand(oSithAssassin, ActionMoveToObject(GetObjectByTag("wp_sith_walk1", 0), 0, 1.0)));
				DelayCommand(0.5, AssignCommand(oTarget, ActionMoveToObject(GetObjectByTag("wp_sith_walk2", 0), 0, 1.0)));
				DelayCommand(0.5, AssignCommand(oSithAssassin, ActionMoveToObject(GetObjectByTag("wp_sith_move1", 0), 0, 1.0)));
				DelayCommand(0.5, AssignCommand(oTarget, ActionMoveToObject(GetObjectByTag("wp_sith_move2", 0), 0, 1.0)));
				effect efVisual = EffectVisualEffect(8001, 0);
				DelayCommand(2.4, AssignCommand(oSithAssassin, ClearAllEffects()));
				DelayCommand(2.4, AssignCommand(oTarget, ClearAllEffects()));
				DelayCommand(2.5, ApplyEffectToObject(1, efVisual, oSithAssassin, 5.0));
				DelayCommand(2.5, ApplyEffectToObject(1, efVisual, oTarget, 5.0));
				object oDoor_enter = GetObjectByTag("door_enter", 0);
				AssignCommand(oDoor_enter, ActionOpenDoor(oDoor_enter));
			}
			break;
		case 1:
			{
				object oTarget2 = GetObjectByTag("SithAssassin", 0);
				object oTarget3 = GetObjectByTag("SithAssassin", 1);
				DelayCommand(0.8, AssignCommand(oTarget2, ActionMoveToObject(GetObjectByTag("wp_sith_move1a", 0), 1, 1.0)));
				DelayCommand(0.8, AssignCommand(oTarget3, ActionMoveToObject(GetObjectByTag("wp_sith_move2a", 0), 1, 1.0)));
				DelayCommand(0.90000004, AssignCommand(oTarget2, ActionDoCommand(ChangeToStandardFaction(oTarget2, 1))));
				DelayCommand(0.90000004, AssignCommand(oTarget3, ActionDoCommand(ChangeToStandardFaction(oTarget3, 1))));
			}
			break;
		case 2:
			{
				object oTarget4 = GetObjectByTag("door_enter", 0);
				AssignCommand(oTarget4, ActionCloseDoor(oTarget4));
			}
			break;
		case 3:
			{
				object oTarget5 = GetObjectByTag("SithAssassin", 0);
				object oTarget6 = GetObjectByTag("SithAssassin", 1);
				effect effect3 = EffectVisualEffect(8000, 0);
				ApplyEffectToObject(1, effect3, oTarget5, 20.0);
				ApplyEffectToObject(1, effect3, oTarget6, 20.0);
				object oDarthSion = GetObjectByTag("DarthSion", 0);
				AssignCommand(oDarthSion, ActionPlayAnimation(35, 1.0, (-1.0)));
				DelayCommand(6.0, SetDialogPlaceableCamera(8));
			}
			break;
		case 4:
			DelayCommand(3.0, DestroyObject(GetObjectByTag("DarthSion", 0), 0.0, 0, 0.0, 0));
			break;
	}
}
