/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-120675 : ℚ) / 288230376151711744, (482699 : ℚ) / 1152921504606846976⟩, ⟨(-387167 : ℚ) / 1152921504606846976, (387177 : ℚ) / 1152921504606846976⟩, ⟨(-46081 : ℚ) / 576460752303423488, (23041 : ℚ) / 288230376151711744⟩], ![⟨(-68709921 : ℚ) / 576460752303423488, (137419841 : ℚ) / 1152921504606846976⟩, ⟨(-110263899 : ℚ) / 1152921504606846976, (6891493 : ℚ) / 72057594037927936⟩, ⟨(-25481691 : ℚ) / 1152921504606846976, (3185211 : ℚ) / 144115188075855872⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state19, box19⟩

end ABCFlow.Leg4Tangent.Q1
