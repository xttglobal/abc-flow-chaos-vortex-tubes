/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-207819989331 : ℚ) / 1152921504606846976, (207819988941 : ℚ) / 1152921504606846976⟩, ⟨(-78889593753 : ℚ) / 1152921504606846976, (78889593755 : ℚ) / 1152921504606846976⟩, ⟨(-36027327267 : ℚ) / 576460752303423488, (72054654529 : ℚ) / 1152921504606846976⟩], ![⟨(-196519362295 : ℚ) / 144115188075855872, (1572154900487 : ℚ) / 1152921504606846976⟩, ⟨(-142378827481 : ℚ) / 288230376151711744, (284757654963 : ℚ) / 576460752303423488⟩, ⟨(-519609693101 : ℚ) / 1152921504606846976, (259804846551 : ℚ) / 576460752303423488⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state84, box84⟩

end ABCFlow.Leg8Tangent.Q0
