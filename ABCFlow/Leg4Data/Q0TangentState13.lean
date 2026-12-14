/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-103349 : ℚ) / 576460752303423488, (206701 : ℚ) / 1152921504606846976⟩, ⟨(-73477 : ℚ) / 576460752303423488, (146951 : ℚ) / 1152921504606846976⟩, ⟨(-10835 : ℚ) / 144115188075855872, (21669 : ℚ) / 288230376151711744⟩], ![⟨(-14880495 : ℚ) / 288230376151711744, (59521983 : ℚ) / 1152921504606846976⟩, ⟨(-42445797 : ℚ) / 1152921504606846976, (42445795 : ℚ) / 1152921504606846976⟩, ⟨(-25102015 : ℚ) / 1152921504606846976, (25102015 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state13, box13⟩

end ABCFlow.Leg4Tangent.Q0
