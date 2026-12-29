#include "k_inc_utility"

void main() {
	if (IsDark()) {
		GrantSpell(177, GetFirstPC());
	}
	else {
		GrantSpell(180, GetFirstPC());
	}
}
