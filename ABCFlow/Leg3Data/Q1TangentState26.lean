/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-897045 : ℚ) / 576460752303423488, (448527 : ℚ) / 288230376151711744⟩, ⟨(-347231 : ℚ) / 288230376151711744, (694461 : ℚ) / 576460752303423488⟩, ⟨(-276895 : ℚ) / 1152921504606846976, (138447 : ℚ) / 576460752303423488⟩], ![⟨(-226878133 : ℚ) / 576460752303423488, (226878137 : ℚ) / 576460752303423488⟩, ⟨(-87052555 : ℚ) / 288230376151711744, (348210227 : ℚ) / 1152921504606846976⟩, ⟨(-30046301 : ℚ) / 576460752303423488, (60092601 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state26, box26⟩

end ABCFlow.Leg3Tangent.Q1
