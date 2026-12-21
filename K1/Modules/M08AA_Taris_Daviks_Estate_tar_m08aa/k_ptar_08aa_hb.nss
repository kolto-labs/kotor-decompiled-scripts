#include "k_inc_utility"
#include "k_inc_tar_estate"

void DamagePartyNearExplosion(object oExplosion) {
	int nPartyIndex;
	object oNPC;
	FireExplosion(oExplosion);
	nPartyIndex = 0;
	while ((nPartyIndex < GetPartyMemberCount())) {
		oNPC = GetPartyMemberByIndex(nPartyIndex);
		if ((GetDistanceBetween(oExplosion, oNPC) <= 5.0)) {
			ApplyEffectToObject(0, EffectDamage((Random(16) + 5), 8, 0), oNPC, 0.0);
		}
		(nPartyIndex++);
	}
}

void main() {
	if (GetGlobalBoolean("TAR_ESTATEEXPLOSIONS")) {
		object oExplosion;
		int nRandom;
		int nExplosion = 0;
		while ((nExplosion < 3)) {
			nRandom = Random(30);
			oExplosion = GetObjectByTag("tar08_wpexplosion", nRandom);
			DelayCommand((nExplosion * 1.0), DamagePartyNearExplosion(oExplosion));
			(nExplosion++);
		}
	}
}
