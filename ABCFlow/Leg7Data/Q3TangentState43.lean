/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-12327293 : ℚ) / 144115188075855872, (98618297 : ℚ) / 1152921504606846976⟩, ⟨(-12094207 : ℚ) / 576460752303423488, (3023551 : ℚ) / 144115188075855872⟩, ⟨(-15350307 : ℚ) / 1152921504606846976, (3837577 : ℚ) / 288230376151711744⟩], ![⟨(-5762750171 : ℚ) / 576460752303423488, (11525500511 : ℚ) / 1152921504606846976⟩, ⟨(-1611915741 : ℚ) / 1152921504606846976, (1611915753 : ℚ) / 1152921504606846976⟩, ⟨(-307635359 : ℚ) / 576460752303423488, (9613605 : ℚ) / 18014398509481984⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state43, box43⟩

end ABCFlow.Leg7Tangent.Q3
