/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-1660203813 : ℚ) / 1152921504606846976, (830101717 : ℚ) / 576460752303423488⟩, ⟨(-297022475 : ℚ) / 576460752303423488, (297022473 : ℚ) / 576460752303423488⟩, ⟨(-483867687 : ℚ) / 1152921504606846976, (483867687 : ℚ) / 1152921504606846976⟩], ![⟨(-41858092489 : ℚ) / 576460752303423488, (41858093573 : ℚ) / 576460752303423488⟩, ⟨(-3333378519 : ℚ) / 576460752303423488, (3333378523 : ℚ) / 576460752303423488⟩, ⟨(-4941727367 : ℚ) / 1152921504606846976, (617715921 : ℚ) / 144115188075855872⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state55, box55⟩

end ABCFlow.Leg8Tangent.Q0
