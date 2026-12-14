/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-2915848093 : ℚ) / 288230376151711744, (728962017 : ℚ) / 72057594037927936⟩, ⟨(-175099335 : ℚ) / 18014398509481984, (11206357441 : ℚ) / 1152921504606846976⟩, ⟨(-9783253413 : ℚ) / 1152921504606846976, (2445813353 : ℚ) / 288230376151711744⟩], ![⟨(-102242901995 : ℚ) / 576460752303423488, (102242902235 : ℚ) / 576460752303423488⟩, ⟨(-90590687483 : ℚ) / 1152921504606846976, (22647671871 : ℚ) / 288230376151711744⟩, ⟨(-19671489921 : ℚ) / 288230376151711744, (78685959685 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state65, box65⟩

end ABCFlow.N0ReturnTangent.Q0
