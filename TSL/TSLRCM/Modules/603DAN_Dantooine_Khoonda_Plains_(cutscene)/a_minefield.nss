// Prototypes
void sub3(object objectParam1);
void sub2(int intParam1);
void sub1();

void sub3(object objectParam1) {
	effect efDamage = EffectDamage(1000, 8, 0);
	effect efVisual = EffectVisualEffect(3003, 0);
	ApplyEffectToObject(0, efDamage, objectParam1, 0.0);
	ApplyEffectToObject(0, efVisual, objectParam1, 0.0);
}

void sub2(int intParam1) {
	if (intParam1 == 1) {
	}
	else {
		if (intParam1 == 2) {
			object oMine_merc = GetObjectByTag("mine_merc", 0);
			object oTarget = GetObjectByTag("mine_merc", 1);
			object oTarget2 = GetObjectByTag("mine_merc", 2);
			DelayCommand(3.0, sub3(oMine_merc));
			DelayCommand(3.5, sub3(oTarget));
			DelayCommand(5.0, sub3(oTarget2));
		}
		else {
			if (intParam1 == 3) {
				object oTarget3 = GetObjectByTag("mine_merc", 0);
				object oTarget4 = GetObjectByTag("mine_merc", 1);
				object oTarget5 = GetObjectByTag("mine_merc", 2);
				object oTarget6 = GetObjectByTag("mine_merc", 3);
				object oTarget7 = GetObjectByTag("mine_merc", 4);
				object oTarget8 = GetObjectByTag("mine_merc", 5);
				object oTarget9 = GetObjectByTag("mine_merc", 6);
				DelayCommand(3.0, sub3(oTarget3));
				DelayCommand(3.8, sub3(oTarget4));
				DelayCommand(4.0, sub3(oTarget5));
				DelayCommand(4.2, sub3(oTarget6));
				DelayCommand(5.0, sub3(oTarget7));
				DelayCommand(5.7, sub3(oTarget8));
				DelayCommand(6.6, sub3(oTarget9));
			}
		}
	}
}

void sub1() {
	int int1 = 1;
	while (int1 < 8) {
		{
			string string1 = ("WP_merc_0" + IntToString(int1));
			object oTarget10 = GetObjectByTag(string1, 0);
			object oG_merc_az002 = CreateObject(1, "g_merc_az002", GetLocation(oTarget10), 0);
			if (!GetIsObjectValid(oG_merc_az002)) {
				AssignCommand(oG_merc_az002, ClearAllActions());
			}
			AssignCommand(oG_merc_az002, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_front_atk_1", 0)), 1));
			AssignCommand(oG_merc_az002, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_front_atk_2", 0)), 1));
			AssignCommand(oG_merc_az002, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_front_atk_3", 0)), 1));
		}
		(int1++);
	}
}

void main() {
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	SetFadeUntilScript();
	ExecuteScript("a_clear_turrets", GetFirstPC(), 0xFFFFFFFF);
	sub1();
	int nParam1 = GetScriptParameter(1);
	DelayCommand(1.0, sub2(nParam1));
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
}
