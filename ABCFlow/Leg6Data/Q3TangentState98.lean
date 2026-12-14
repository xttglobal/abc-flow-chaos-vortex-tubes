/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-18532225311 : ℚ) / 1152921504606846976, (9266112577 : ℚ) / 576460752303423488⟩, ⟨(-9929028763 : ℚ) / 576460752303423488, (19858057517 : ℚ) / 1152921504606846976⟩, ⟨(-136726651 : ℚ) / 576460752303423488, (273453301 : ℚ) / 1152921504606846976⟩], ![⟨(-317646433513 : ℚ) / 1152921504606846976, (317646433529 : ℚ) / 1152921504606846976⟩, ⟨(-317396087413 : ℚ) / 1152921504606846976, (317396087383 : ℚ) / 1152921504606846976⟩, ⟨(-2143567661 : ℚ) / 576460752303423488, (1071783831 : ℚ) / 288230376151711744⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state98, box98⟩

end ABCFlow.Leg6Tangent.Q3
