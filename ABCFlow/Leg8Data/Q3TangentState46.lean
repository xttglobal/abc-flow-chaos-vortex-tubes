/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-191468287 : ℚ) / 1152921504606846976, (2991693 : ℚ) / 18014398509481984⟩, ⟨(-39809005 : ℚ) / 1152921504606846976, (39809015 : ℚ) / 1152921504606846976⟩, ⟨(-1963873 : ℚ) / 72057594037927936, (1963873 : ℚ) / 72057594037927936⟩], ![⟨(-4591285807 : ℚ) / 288230376151711744, (4591285833 : ℚ) / 288230376151711744⟩, ⟨(-759481373 : ℚ) / 576460752303423488, (1518962753 : ℚ) / 1152921504606846976⟩, ⟨(-740704405 : ℚ) / 1152921504606846976, (740704405 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state46, box46⟩

end ABCFlow.Leg8Tangent.Q3
