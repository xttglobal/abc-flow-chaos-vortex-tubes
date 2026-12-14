/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-2860337 : ℚ) / 144115188075855872, (715083 : ℚ) / 36028797018963968⟩, ⟨(-8064783 : ℚ) / 1152921504606846976, (4032385 : ℚ) / 576460752303423488⟩, ⟨(-3480201 : ℚ) / 1152921504606846976, (3480201 : ℚ) / 1152921504606846976⟩], ![⟨(-118669047 : ℚ) / 36028797018963968, (3797409475 : ℚ) / 1152921504606846976⟩, ⟨(-257987351 : ℚ) / 288230376151711744, (128993675 : ℚ) / 144115188075855872⟩, ⟨(-17205659 : ℚ) / 72057594037927936, (275290545 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state37, box37⟩

end ABCFlow.Leg2Tangent.Q1
