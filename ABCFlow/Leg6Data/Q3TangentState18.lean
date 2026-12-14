/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-257457 : ℚ) / 288230376151711744, (1029827 : ℚ) / 1152921504606846976⟩, ⟨(-648779 : ℚ) / 576460752303423488, (1297571 : ℚ) / 1152921504606846976⟩, ⟨(-363173 : ℚ) / 1152921504606846976, (90793 : ℚ) / 288230376151711744⟩], ![⟨(-5733163 : ℚ) / 576460752303423488, (1433291 : ℚ) / 144115188075855872⟩, ⟨(-7125357 : ℚ) / 576460752303423488, (14250717 : ℚ) / 1152921504606846976⟩, ⟨(-4442035 : ℚ) / 1152921504606846976, (4442035 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state18, box18⟩

end ABCFlow.Leg6Tangent.Q3
