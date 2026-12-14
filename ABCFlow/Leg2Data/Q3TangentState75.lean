/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-137171717 : ℚ) / 4503599627370496, (17557979775 : ℚ) / 576460752303423488⟩, ⟨(-33006010123 : ℚ) / 1152921504606846976, (33006010125 : ℚ) / 1152921504606846976⟩, ⟨(-32106572019 : ℚ) / 1152921504606846976, (16053286011 : ℚ) / 576460752303423488⟩], ![⟨(-84161927065 : ℚ) / 288230376151711744, (168323853877 : ℚ) / 576460752303423488⟩, ⟨(-279293735537 : ℚ) / 1152921504606846976, (17455858471 : ℚ) / 72057594037927936⟩, ⟨(-67532366209 : ℚ) / 288230376151711744, (270129464829 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state75, box75⟩

end ABCFlow.Leg2Tangent.Q3
