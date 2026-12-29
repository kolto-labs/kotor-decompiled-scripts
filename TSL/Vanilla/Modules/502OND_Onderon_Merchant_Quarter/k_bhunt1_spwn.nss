void main() {
	if (!GetLocalBoolean(OBJECT_SELF, 40)) {
		location lLoc = GetLocation(GetObjectByTag("wp_bh1_spawn", 0));
		CreateObject(1, "npc_bhunter1", lLoc, 0);
		SetLocalBoolean(OBJECT_SELF, 40, 1);
	}
}
