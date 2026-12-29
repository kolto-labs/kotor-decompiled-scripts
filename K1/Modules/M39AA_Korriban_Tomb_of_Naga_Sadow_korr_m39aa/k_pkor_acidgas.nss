void main() {
	object oNPC = GetPartyMemberByIndex(0);
	location lLoc = GetLocation(oNPC);
	effect efVisual = EffectVisualEffect(3006, 0);
	ApplyEffectAtLocation(0, efVisual, lLoc, 0.0);
}
