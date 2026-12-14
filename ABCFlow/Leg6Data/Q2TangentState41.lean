/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-31271877 : ℚ) / 288230376151711744, (125087507 : ℚ) / 1152921504606846976⟩, ⟨(-18034221 : ℚ) / 288230376151711744, (72136877 : ℚ) / 1152921504606846976⟩, ⟨(-32236907 : ℚ) / 576460752303423488, (4029613 : ℚ) / 72057594037927936⟩], ![⟨(-907236125 : ℚ) / 288230376151711744, (3628944505 : ℚ) / 1152921504606846976⟩, ⟨(-2145935233 : ℚ) / 1152921504606846976, (2145935229 : ℚ) / 1152921504606846976⟩, ⟨(-1996888061 : ℚ) / 1152921504606846976, (1996888059 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state41, box41⟩

end ABCFlow.Leg6Tangent.Q2
