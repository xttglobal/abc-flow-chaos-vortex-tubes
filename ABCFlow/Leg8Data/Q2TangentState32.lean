/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-3909419 : ℚ) / 576460752303423488, (3909409 : ℚ) / 576460752303423488⟩, ⟨(-2327955 : ℚ) / 576460752303423488, (4655893 : ℚ) / 1152921504606846976⟩, ⟨(-166591 : ℚ) / 144115188075855872, (1332727 : ℚ) / 1152921504606846976⟩], ![⟨(-692056075 : ℚ) / 576460752303423488, (1384112149 : ℚ) / 1152921504606846976⟩, ⟨(-188220631 : ℚ) / 288230376151711744, (752882501 : ℚ) / 1152921504606846976⟩, ⟨(-153060133 : ℚ) / 1152921504606846976, (153060133 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state32, box32⟩

end ABCFlow.Leg8Tangent.Q2
