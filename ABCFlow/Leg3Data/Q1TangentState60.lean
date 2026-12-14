/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-543650435 : ℚ) / 144115188075855872, (4349204935 : ℚ) / 1152921504606846976⟩, ⟨(-2197481111 : ℚ) / 1152921504606846976, (1098740555 : ℚ) / 576460752303423488⟩, ⟨(-2277208337 : ℚ) / 1152921504606846976, (1138604169 : ℚ) / 576460752303423488⟩], ![⟨(-40656746933 : ℚ) / 288230376151711744, (81313494613 : ℚ) / 576460752303423488⟩, ⟨(-23953390645 : ℚ) / 1152921504606846976, (2994173831 : ℚ) / 144115188075855872⟩, ⟨(-24347106703 : ℚ) / 1152921504606846976, (6086776675 : ℚ) / 288230376151711744⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state60, box60⟩

end ABCFlow.Leg3Tangent.Q1
