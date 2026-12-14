/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-434873648311 : ℚ) / 288230376151711744, (869747295589 : ℚ) / 576460752303423488⟩, ⟨(-1177346112963 : ℚ) / 1152921504606846976, (294336528235 : ℚ) / 288230376151711744⟩, ⟨(-539797640161 : ℚ) / 1152921504606846976, (539797640143 : ℚ) / 1152921504606846976⟩], ![⟨(-11277730927287 : ℚ) / 1152921504606846976, (11277730927491 : ℚ) / 1152921504606846976⟩, ⟨(-7402223475273 : ℚ) / 1152921504606846976, (3701111737645 : ℚ) / 576460752303423488⟩, ⟨(-1667658654573 : ℚ) / 576460752303423488, (416914663645 : ℚ) / 144115188075855872⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state118, box118⟩

end ABCFlow.Leg7Tangent.Q1
