/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-276127 : ℚ) / 144115188075855872, (2209011 : ℚ) / 1152921504606846976⟩, ⟨(-428271 : ℚ) / 288230376151711744, (1713073 : ℚ) / 1152921504606846976⟩, ⟨(-342335 : ℚ) / 1152921504606846976, (5349 : ℚ) / 18014398509481984⟩], ![⟨(-454899351 : ℚ) / 1152921504606846976, (227449681 : ℚ) / 576460752303423488⟩, ⟨(-87451535 : ℚ) / 288230376151711744, (349806125 : ℚ) / 1152921504606846976⟩, ⟨(-60657431 : ℚ) / 1152921504606846976, (60657433 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state26, box26⟩

end ABCFlow.Leg8Tangent.Q2
