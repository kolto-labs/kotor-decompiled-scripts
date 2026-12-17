void main() {
	int nUser = GetUserDefinedEventNumber();
	ApplyEffectToObject(0, EffectDamage(nUser, 2, 0), OBJECT_SELF, 0.0);
}
