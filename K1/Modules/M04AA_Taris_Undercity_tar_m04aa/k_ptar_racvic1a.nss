#include "k_inc_utility"

// Prototypes
void SpawnRakghoul(location lSpawn);

void TransformRakghoulVictim(object oVictim);

void SpawnRakghoul(location lSpawn) {
	CreateObject(1, "tar04_rakghoulvi", lSpawn, 0);
}

void TransformRakghoulVictim(object oVictim) {
	location lVictim = GetLocation(oVictim);
	object oGraveyard = GetObjectByTag("ptar_wpgraveyard", 0);
	UT_TeleportPartyMember(oVictim, GetLocation(oGraveyard));
	SpawnRakghoul(lVictim);
}

void main() {
	object oRakghoulvic00 = GetObjectByTag("rakghoulvic00", 0);
	object oRakghoulvic01 = GetObjectByTag("rakghoulvic01", 0);
	object oRakghoulvic02 = GetObjectByTag("rakghoulvic02", 0);
	PlaySound("cs_ghoulchange");
	TransformRakghoulVictim(oRakghoulvic00);
	TransformRakghoulVictim(oRakghoulvic01);
	TransformRakghoulVictim(oRakghoulvic02);
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
}
