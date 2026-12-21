#include "k_inc_unk_early"

void main() {

	UNK_SetRedRakataHostile();

	CreateObject(OBJECT_TYPE_CREATURE, "g_rakatan04", GetLocation(GetObjectByTag("rakspawn1", 0)), FALSE);
	CreateObject(OBJECT_TYPE_CREATURE, "g_rakatan05", GetLocation(GetObjectByTag("rakspawn2", 0)), FALSE);
	DelayCommand(1.0, GN_DetermineCombatRound(OBJECT_INVALID));
}
