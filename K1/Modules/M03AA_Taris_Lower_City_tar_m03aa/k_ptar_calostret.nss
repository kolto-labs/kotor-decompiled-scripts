#include "k_inc_tar"
#include "k_inc_tar_scene"

void main() {
	ApplyEffectToObject(0, EffectDeath(0, 1), GetObjectByTag("rodian035", 0), 0.0);
	ApplyEffectToObject(0, EffectDeath(0, 1), GetObjectByTag("rodian036", 0), 0.0);
	TAR_SetActorForCleanup(GetObjectByTag("calo032", 0));
	TAR_PlotMoveObject(GetObjectByTag("tar03_sw03aae", 0), 0);
}
