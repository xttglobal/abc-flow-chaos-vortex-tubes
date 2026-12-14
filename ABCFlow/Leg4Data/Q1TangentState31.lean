/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-2324373 : ℚ) / 576460752303423488, (2324387 : ℚ) / 576460752303423488⟩, ⟨(-3021817 : ℚ) / 1152921504606846976, (3021845 : ℚ) / 1152921504606846976⟩, ⟨(-803857 : ℚ) / 1152921504606846976, (803859 : ℚ) / 1152921504606846976⟩], ![⟨(-138594947 : ℚ) / 144115188075855872, (69297471 : ℚ) / 72057594037927936⟩, ⟨(-335644963 : ℚ) / 576460752303423488, (671289895 : ℚ) / 1152921504606846976⟩, ⟨(-65217591 : ℚ) / 576460752303423488, (65217591 : ℚ) / 576460752303423488⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state31, box31⟩

end ABCFlow.Leg4Tangent.Q1
