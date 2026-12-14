/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State190
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box190 : Fin 2 → JetChecker.Box := ![![⟨(-22778754870327 : ℚ) / 1152921504606846976, (22778754875493 : ℚ) / 1152921504606846976⟩, ⟨(-2594116671935 : ℚ) / 1152921504606846976, (2594116671947 : ℚ) / 1152921504606846976⟩, ⟨(-382686720679 : ℚ) / 288230376151711744, (765373441371 : ℚ) / 576460752303423488⟩], ![⟨(-31022847989213 : ℚ) / 288230376151711744, (31022847988989 : ℚ) / 288230376151711744⟩, ⟨(-6438301767435 : ℚ) / 576460752303423488, (12876603534869 : ℚ) / 1152921504606846976⟩, ⟨(-7480178799423 : ℚ) / 1152921504606846976, (1870044699855 : ℚ) / 288230376151711744⟩]]

def state190 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state190, box190⟩

end ABCFlow.Leg6Tangent.Q0
