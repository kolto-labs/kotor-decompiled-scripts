#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
						}
						else {
							if ((nUser == 1007)) {
							}
							else {
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
										else {
											if ((nUser == 2000)) {
												effect efNext = GetFirstEffect(OBJECT_SELF);
												while (GetIsEffectValid(efNext)) {
													if ((GetEffectType(efNext) == 54)) {
														RemoveEffect(OBJECT_SELF, efNext);
													}
													efNext = GetNextEffect(OBJECT_SELF);
												}
												ClearAllEffects();
												UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
												SetPlotFlag(OBJECT_SELF, 0);
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
