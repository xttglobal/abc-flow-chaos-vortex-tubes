/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-63445113 : ℚ) / 1152921504606846976, (63445079 : ℚ) / 1152921504606846976⟩, ⟨(-8914729 : ℚ) / 576460752303423488, (4457363 : ℚ) / 288230376151711744⟩, ⟨(-4919885 : ℚ) / 576460752303423488, (4919885 : ℚ) / 576460752303423488⟩], ![⟨(-4066071745 : ℚ) / 576460752303423488, (8132143615 : ℚ) / 1152921504606846976⟩, ⟨(-748793027 : ℚ) / 576460752303423488, (374396517 : ℚ) / 288230376151711744⟩, ⟨(-501940925 : ℚ) / 1152921504606846976, (7842827 : ℚ) / 18014398509481984⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state41, box41⟩

end ABCFlow.Leg7Tangent.Q3
