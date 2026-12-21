#include "k_inc_utility"

// Prototypes

void TransformRakghoulVictim(object oVictim);

void TransformRakghoulVictim(object oVictim) {
	location lVictim = GetLocation(oVictim);
	object oGraveyard = GetObjectByTag("ptar_wpgraveyard", 0);
	UT_TeleportPartyMember(oVictim, GetLocation(oGraveyard));
	CreateObject(1, "tar04_rakghoul", lVictim, 0);
}

void main() {
	TransformRakghoulVictim(GetObjectByTag("rakghoulvic00", 0));
	TransformRakghoulVictim(GetObjectByTag("rakghoulvic01", 0));
	TransformRakghoulVictim(GetObjectByTag("rakghoulvic02", 0));
}
