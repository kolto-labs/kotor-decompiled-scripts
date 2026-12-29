void main() {
	string string1 = "g_assassindrd01";
	int int1 = 0;
	object oTarget = GetObjectByTag(string1, int1);
	while (GetIsObjectValid(oTarget)) {
		ApplyEffectToObject(2, EffectBlind(), oTarget, 0.0);
		ApplyEffectToObject(2, EffectStunned(), oTarget, 0.0);
		(int1++);
		oTarget = GetObjectByTag(string1, int1);
	}
}
