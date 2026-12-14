/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-32157435 : ℚ) / 1152921504606846976, (32157263 : ℚ) / 1152921504606846976⟩, ⟨(-11592837 : ℚ) / 1152921504606846976, (5796399 : ℚ) / 576460752303423488⟩, ⟨(-1276035 : ℚ) / 288230376151711744, (1276035 : ℚ) / 288230376151711744⟩], ![⟨(-4716736169 : ℚ) / 1152921504606846976, (4716736189 : ℚ) / 1152921504606846976⟩, ⟨(-1308950913 : ℚ) / 1152921504606846976, (654475457 : ℚ) / 576460752303423488⟩, ⟨(-365538819 : ℚ) / 1152921504606846976, (365538819 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state38, box38⟩

end ABCFlow.Leg7Tangent.Q1
