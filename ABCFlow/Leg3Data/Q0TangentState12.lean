/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-178245 : ℚ) / 1152921504606846976, (178247 : ℚ) / 1152921504606846976⟩, ⟨(-132303 : ℚ) / 1152921504606846976, (132301 : ℚ) / 1152921504606846976⟩, ⟨(-44083 : ℚ) / 576460752303423488, (88167 : ℚ) / 1152921504606846976⟩], ![⟨(-12069727 : ℚ) / 288230376151711744, (48278905 : ℚ) / 1152921504606846976⟩, ⟨(-17980893 : ℚ) / 576460752303423488, (35961787 : ℚ) / 1152921504606846976⟩, ⟨(-375541 : ℚ) / 18014398509481984, (24034629 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state12, box12⟩

end ABCFlow.Leg3Tangent.Q0
