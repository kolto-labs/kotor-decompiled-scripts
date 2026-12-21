#include "k_inc_utility"

// Prototypes
void sub1(object objectParam1);

void sub1(object objectParam1) {
	effect efVisual = EffectVisualEffect(3003, 0);
	ApplyEffectAtLocation(0, efVisual, GetLocation(objectParam1), 0.0);
}

void main() {
	ActionWait(0.5);
	ActionDoCommand(sub1(GetObjectByTag("WP_WIRE_1", 0)));
}
