#include "k_inc_kor35"

void main() {

	SetKelDoubt(3);

	object oSpeaker = GetPCSpeaker();

	AdjustAlignment(oSpeaker, ALIGNMENT_DARK_SIDE, 5);

	object oKel = GetObjectByTag("kor35_kelalgwinn", 0);

	DestroyObject(oKel);
}
