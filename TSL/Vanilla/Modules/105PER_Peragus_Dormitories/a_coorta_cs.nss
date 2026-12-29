void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			{
				object oCoortaThug1 = GetObjectByTag("CoortaThug1", 0);
				AssignCommand(oCoortaThug1, ActionMoveToObject(GetObjectByTag("WP_THUG1_DOOR", 0), 0, 1.0));
				AssignCommand(oCoortaThug1, ActionPlayAnimation(15, 1.0, 1.0));
			}
			break;
		case 1:
			{
				object oHoloDroid = GetObjectByTag("HoloDroid", 0);
				object oTarget = GetObjectByTag("HoloDroid", 1);
				object oTarget2 = GetObjectByTag("HoloDroid", 2);
				AssignCommand(oHoloDroid, ActionMoveToObject(GetObjectByTag("WP_ROBO1_WALK", 0), 0, 1.0));
				AssignCommand(oTarget, ActionMoveToObject(GetObjectByTag("WP_ROBO2_WALK", 0), 0, 1.0));
				AssignCommand(oTarget2, ActionMoveToObject(GetObjectByTag("WP_ROBO3_WALK", 0), 0, 1.0));
			}
			break;
		case 2:
			{
				object oTarget3 = GetObjectByTag("HoloDroid", 0);
				object oTarget4 = GetObjectByTag("HoloDroid", 1);
				object oTarget5 = GetObjectByTag("HoloDroid", 2);
				ChangeToStandardFaction(oTarget3, 11);
				ChangeToStandardFaction(oTarget4, 11);
				ChangeToStandardFaction(oTarget5, 11);
				object oTarget6 = GetObjectByTag("CoortaThug1", 0);
				object oCoortaThug2 = GetObjectByTag("CoortaThug2", 0);
				object oCoorta = GetObjectByTag("Coorta", 0);
				ChangeToStandardFaction(oTarget6, 12);
				ChangeToStandardFaction(oCoortaThug2, 12);
				ChangeToStandardFaction(oCoorta, 12);
				ApplyEffectToObject(2, EffectCutSceneHorrified(), oTarget6, 0.0);
				ApplyEffectToObject(2, EffectCutSceneHorrified(), oCoortaThug2, 0.0);
				ApplyEffectToObject(2, EffectCutSceneHorrified(), oCoorta, 0.0);
				AssignCommand(oTarget3, ActionAttack(oCoortaThug2, 0));
				AssignCommand(oTarget4, ActionAttack(oTarget6, 0));
				AssignCommand(oTarget5, ActionAttack(oCoorta, 0));
			}
			break;
		case 3:
			{
				object oTarget7 = GetObjectByTag("HoloDroid", 0);
				object oTarget8 = GetObjectByTag("HoloDroid", 1);
				object oTarget9 = GetObjectByTag("HoloDroid", 2);
				AssignCommand(oTarget7, ClearAllActions());
				AssignCommand(oTarget8, ClearAllActions());
				AssignCommand(oTarget9, ClearAllActions());
				AssignCommand(oTarget7, ActionMoveToObject(GetObjectByTag("WP_ROBO1_LEAVE", 0), 0, 1.0));
				AssignCommand(oTarget8, ActionMoveToObject(GetObjectByTag("WP_ROBO2_LEAVE", 0), 0, 1.0));
				AssignCommand(oTarget9, ActionMoveToObject(GetObjectByTag("WP_ROBO3_LEAVE", 0), 0, 1.0));
			}
			break;
		case 4:
			CreateObject(1, "g_droid_mine_003", GetLocation(GetObjectByTag("WP_ROBO1_SPAWN", 0)), 0);
			CreateObject(1, "g_droid_mine_003", GetLocation(GetObjectByTag("WP_ROBO2_SPAWN", 0)), 0);
			CreateObject(1, "g_droid_mine_003", GetLocation(GetObjectByTag("WP_ROBO3_SPAWN", 0)), 0);
			break;
	}
}
