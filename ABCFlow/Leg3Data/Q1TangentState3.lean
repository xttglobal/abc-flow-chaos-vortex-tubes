/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-9701 : ℚ) / 576460752303423488, (19403 : ℚ) / 1152921504606846976⟩, ⟨(-17561 : ℚ) / 1152921504606846976, (17561 : ℚ) / 1152921504606846976⟩, ⟨(-15861 : ℚ) / 1152921504606846976, (15861 : ℚ) / 1152921504606846976⟩], ![⟨(-4991089 : ℚ) / 1152921504606846976, (2495545 : ℚ) / 576460752303423488⟩, ⟨(-566413 : ℚ) / 144115188075855872, (566413 : ℚ) / 144115188075855872⟩, ⟨(-4094429 : ℚ) / 1152921504606846976, (2047215 : ℚ) / 576460752303423488⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state3, box3⟩

end ABCFlow.Leg3Tangent.Q1
