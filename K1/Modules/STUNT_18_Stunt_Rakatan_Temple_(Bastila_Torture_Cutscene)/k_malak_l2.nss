void main() {

	effect eBeamRH = EffectBeam(VFX_BEAM_LIGHTNING_DARK_L, GetObjectByTag("DarthMalak", 0), BODY_NODE_HAND_RIGHT, FALSE);
	effect eBeamLH = EffectBeam(VFX_BEAM_LIGHTNING_DARK_L, GetObjectByTag("DarthMalak", 0), BODY_NODE_HAND_LEFT, FALSE);
	effect eLgtning = EffectVisualEffect(VFX_PRO_LIGHTNING_L, FALSE);

	DelayCommand(0.0, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eBeamRH, GetObjectByTag("Invisible", 0), 1.5));
	DelayCommand(0.0, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eBeamLH, GetObjectByTag("Invisible", 0), 1.5));
	DelayCommand(0.0, PlayRoomAnimation("StuntRoom44aa", ANIMATION_ROOM_SCRIPTLOOP02));
	DelayCommand(1.5, PlayRoomAnimation("StuntRoom44aa", ANIMATION_ROOM_SCRIPTLOOP01));
	DelayCommand(2.0, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eBeamRH, GetObjectByTag("Bastila", 0), 3.0));
	DelayCommand(2.0, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eBeamLH, GetObjectByTag("Bastila", 0), 3.0));
	DelayCommand(3.0, PlayRoomAnimation("StuntRoom44aa", ANIMATION_ROOM_SCRIPTLOOP02));
	DelayCommand(2.0, ApplyEffectToObject(DURATION_TYPE_INSTANT, eLgtning, GetObjectByTag("Bastila", 0)));
	DelayCommand(2.7, ApplyEffectToObject(DURATION_TYPE_INSTANT, eLgtning, GetObjectByTag("Bastila", 0)));
	DelayCommand(3.4, ApplyEffectToObject(DURATION_TYPE_INSTANT, eLgtning, GetObjectByTag("Bastila", 0)));
	DelayCommand(4.1, ApplyEffectToObject(DURATION_TYPE_INSTANT, eLgtning, GetObjectByTag("Bastila", 0)));
}
