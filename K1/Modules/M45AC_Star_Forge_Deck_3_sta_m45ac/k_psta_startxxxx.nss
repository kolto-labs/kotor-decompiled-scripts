#include "k_inc_utility"

void SpawnTestDroid(location lSpawn) {
	CreateObject(1, "test_droid", lSpawn, 0);
}

void main() {
	location lSpawn = GetLocation(GetObjectByTag("test_droid_spawn", 0));
	object oTestDroid = GetObjectByTag("test_droid", 0);
	if (GetIsObjectValid(oTestDroid)) {
		DestroyObject(oTestDroid, 0.0, 1, 0.0);
		SpawnTestDroid(lSpawn);
	}
	else {
		SpawnTestDroid(lSpawn);
	}
}
