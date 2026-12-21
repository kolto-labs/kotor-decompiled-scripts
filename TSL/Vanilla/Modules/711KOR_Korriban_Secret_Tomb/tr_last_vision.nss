#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 0) && (nAlign < 20))) {
		return 1;
	}
	else {
		return 0;
	}
}

void main() {
	if ((GetGlobalNumber("711KOR_Vision_Track") <= 5)) {
		return;
	}
	object oEntering = GetEnteringObject();
	if ((!GetIsPartyLeader(oEntering))) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 34)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 34, 1);
	AurPostString("tr_last_vision: entered..", 5, 5, 5.0);
	object oG_darkpc_male;
	object oWp_pcfoil = GetObjectByTag("wp_pcfoil", 0);
	int int4 = ((GetLevelByPosition(1, GetFirstPC()) + GetLevelByPosition(2, GetFirstPC())) - 10);
	effect efHeal;
	if ((!sub1())) {
		SetMinOneHP(oEntering, 1);
	}
	SetGlobalNumber("711KOR_Vision_Track", 9);
	if ((GetGender(oEntering) == 1)) {
		oG_darkpc_male = CreateObject(1, "g_darkpc", GetLocation(oWp_pcfoil), 0);
	}
	else {
		oG_darkpc_male = CreateObject(1, "g_darkpc_male", GetLocation(oWp_pcfoil), 0);
	}
	DuplicateHeadAppearance(oG_darkpc_male, GetFirstPC());
	efHeal = EffectAttackIncrease(int4, 0);
	ApplyEffectToObject(2, efHeal, oG_darkpc_male, 0.0);
	SetMaxHitPoints(oG_darkpc_male, (GetMaxHitPoints(oG_darkpc_male) + (9 * int4)));
	efHeal = EffectHeal(100);
	ApplyEffectToObject(2, efHeal, oG_darkpc_male, 0.0);
}
