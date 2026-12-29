void main() {
	object oCoortaCS2 = GetObjectByTag("CoortaCS2", 0);
	object oTarget = GetObjectByTag("CoortaCS2", 1);
	DestroyObject(oCoortaCS2, 0.0, 0, 0.0, 0);
	DestroyObject(oTarget, 0.0, 0, 0.0, 0);
	DestroyObject(GetObjectByTag("CoortaCS", 0), 0.0, 0, 0.0, 0);
	DestroyObject(GetObjectByTag("MineFor", 0), 0.0, 0, 0.0, 0);
}
