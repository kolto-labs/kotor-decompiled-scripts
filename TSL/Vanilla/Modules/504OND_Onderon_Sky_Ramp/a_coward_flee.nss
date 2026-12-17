#include "k_inc_generic"

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			{
				object oVaklu_sergeant3;
				object oVa_troop_coward;
				oVaklu_sergeant3 = GetObjectByTag("vaklu_sergeant3", 0);
				int int3 = 2;
				while ((int3 <= 8)) {
				oVa_troop_coward = GetObjectByTag("va_troop_coward", int3);
				if (GetIsObjectValid(oVa_troop_coward)) {
					DelayCommand(0.2, AssignCommand(oVa_troop_coward, ActionMoveToObject(GetWaypointByTag("wp_coward"), 1, 1.0)));
				}
					(int3++);
				}
				DelayCommand(0.2, ActionMoveToObject(GetWaypointByTag("wp_coward_move"), 1, 1.0));
			}
			break;
		case 1:
			{
				int int5 = 4;
				while ((int5 <= 8)) {
				{
					object object7 = GetObjectByTag("va_troop_coward", int5);
					if (GetIsObjectValid(object7)) {
						DestroyObject(object7, 0.0, 1, 0.0, 0);
					}
				}
					(int5++);
				}
				object object9 = GetObjectByTag("va_troop_coward", 0);
				object object11 = GetObjectByTag("va_troop_coward", 1);
				object object13 = GetObjectByTag("va_troop_coward", 2);
				object object15 = GetObjectByTag("va_troop_coward", 3);
				object oG_DARKJEDI04 = GetObjectByTag("G_DARKJEDI04", 0);
				AssignCommand(object13, ActionJumpToObject(GetObjectByTag("wp_flee1", 0), 1));
				AssignCommand(object15, ActionJumpToObject(GetObjectByTag("wp_flee3", 0), 1));
				AssignCommand(object13, ActionMoveToObject(GetObjectByTag("wp_coward", 0), 1, 1.0));
				AssignCommand(object15, ActionMoveToObject(GetObjectByTag("wp_coward", 0), 1, 1.0));
				AssignCommand(object9, ActionJumpToObject(GetObjectByTag("wp_sith_cutdown1a", 0), 1));
				AssignCommand(object11, ActionJumpToObject(GetObjectByTag("wp_sith_cutdown2a", 0), 1));
				AssignCommand(object9, ActionMoveToObject(GetObjectByTag("wp_sith_cutdown1", 0), 1, 1.0));
				AssignCommand(object11, ActionMoveToObject(GetObjectByTag("wp_sith_cutdown2", 0), 1, 1.0));
				AssignCommand(object9, ActionWait(3.0));
				AssignCommand(object11, ActionWait(3.0));
				AssignCommand(object9, ActionPlayAnimation(104, 1.0, 1.0));
				AssignCommand(object11, ActionPlayAnimation(104, 1.0, 1.0));
				DelayCommand(3.0, AssignCommand(oG_DARKJEDI04, ActionMoveToObject(GetObjectByTag("wp_sith_lord", 0), 0, 1.0)));
			}
			break;
		case 2:
			{
				object object28 = GetObjectByTag("G_DARKJEDI04", 0);
				object object30 = GetObjectByTag("va_troop_coward", 0);
				object object32 = GetObjectByTag("va_troop_coward", 1);
				SetLocalBoolean(object30, 45, 1);
				SetLocalBoolean(object32, 45, 1);
				ApplyEffectToObject(2, EffectCutSceneHorrified(), object32, 0.0);
				ChangeToStandardFaction(object28, 11);
				ChangeToStandardFaction(object30, 12);
				ChangeToStandardFaction(object32, 12);
				AssignCommand(object28, ActionCastSpellAtObject(9, object30, 1, 0, 0, 0, 0));
				AssignCommand(object28, ActionCastSpellAtObject(43, object32, 1, 0, 0, 0, 0));
				DelayCommand(2.0, ChangeToStandardFaction(object30, 5));
				DelayCommand(2.6, ApplyEffectToObject(2, EffectDeath(0, 1, 0), object30, 0.0));
				DelayCommand(3.5, ApplyEffectToObject(2, EffectDeath(0, 1, 0), object32, 0.0));
				DelayCommand(3.5, ChangeToStandardFaction(object32, 5));
				DelayCommand(4.0, SetLightsaberPowered(GetObjectByTag("SithAppren", 0), 1, 1, 1));
				DelayCommand(4.0, SetLightsaberPowered(GetObjectByTag("SithAppren", 1), 1, 1, 1));
			}
			break;
		case 3:
			DestroyObject(GetObjectByTag("va_troop_coward", 3), 0.0, 1, 0.0, 0);
			DestroyObject(GetObjectByTag("va_troop_coward", 2), 0.0, 1, 0.0, 0);
			DestroyObject(GetObjectByTag("va_troop_coward", 1), 0.0, 1, 0.0, 0);
			DestroyObject(GetObjectByTag("va_troop_coward", 0), 0.0, 1, 0.0, 0);
			AssignCommand(GetObjectByTag("G_DARKJEDI04", 0), ActionMoveToObject(GetObjectByTag("wp_sith_move1", 0), 1, 1.0));
			AssignCommand(GetObjectByTag("SithAppren", 0), ActionMoveToObject(GetObjectByTag("wp_sith_move2", 0), 1, 1.0));
			AssignCommand(GetObjectByTag("SithAppren", 1), ActionMoveToObject(GetObjectByTag("wp_sith_move3", 0), 1, 1.0));
			DelayCommand(4.0, ChangeToStandardFaction(GetObjectByTag("vaklu_sergeant3", 0), 1));
			DelayCommand(5.0, ChangeToStandardFaction(GetObjectByTag("G_DARKJEDI04", 0), 1));
			DelayCommand(5.0, ChangeToStandardFaction(GetObjectByTag("SithAppren", 0), 1));
			DelayCommand(5.0, ChangeToStandardFaction(GetObjectByTag("SithAppren", 1), 1));
			DelayCommand(6.0, AssignCommand(GetObjectByTag("G_DARKJEDI04", 0), ActionAttack(GetFirstPC(), 0)));
			DelayCommand(6.0, AssignCommand(GetObjectByTag("SithAppren", 0), ActionAttack(GetFirstPC(), 0)));
			DelayCommand(6.0, AssignCommand(GetObjectByTag("SithAppren", 1), ActionAttack(GetFirstPC(), 0)));
			break;
	}
}
