/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-55083 : ℚ) / 288230376151711744, (220335 : ℚ) / 1152921504606846976⟩, ⟨(-156687 : ℚ) / 1152921504606846976, (156685 : ℚ) / 1152921504606846976⟩, ⟨(-92469 : ℚ) / 1152921504606846976, (92469 : ℚ) / 1152921504606846976⟩], ![⟨(-29872209 : ℚ) / 576460752303423488, (1867013 : ℚ) / 36028797018963968⟩, ⟨(-21309557 : ℚ) / 576460752303423488, (10654779 : ℚ) / 288230376151711744⟩, ⟨(-25219243 : ℚ) / 1152921504606846976, (1576203 : ℚ) / 72057594037927936⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state13, box13⟩

end ABCFlow.Leg3Tangent.Q0
