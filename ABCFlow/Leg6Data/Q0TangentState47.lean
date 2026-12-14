/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-141636933 : ℚ) / 576460752303423488, (283273855 : ℚ) / 1152921504606846976⟩, ⟨(-50346595 : ℚ) / 1152921504606846976, (12586649 : ℚ) / 288230376151711744⟩, ⟨(-2105635 : ℚ) / 18014398509481984, (134760629 : ℚ) / 1152921504606846976⟩], ![⟨(-8509612537 : ℚ) / 1152921504606846976, (8509612525 : ℚ) / 1152921504606846976⟩, ⟨(-380046345 : ℚ) / 288230376151711744, (1520185373 : ℚ) / 1152921504606846976⟩, ⟨(-4186869571 : ℚ) / 1152921504606846976, (4186869559 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state47, box47⟩

end ABCFlow.Leg6Tangent.Q0
