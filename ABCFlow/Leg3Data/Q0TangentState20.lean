/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-300339 : ℚ) / 576460752303423488, (150171 : ℚ) / 288230376151711744⟩, ⟨(-487219 : ℚ) / 1152921504606846976, (243607 : ℚ) / 576460752303423488⟩, ⟨(-53199 : ℚ) / 576460752303423488, (106397 : ℚ) / 1152921504606846976⟩], ![⟨(-160226243 : ℚ) / 1152921504606846976, (160226247 : ℚ) / 1152921504606846976⟩, ⟨(-130052079 : ℚ) / 1152921504606846976, (32513021 : ℚ) / 288230376151711744⟩, ⟨(-13619529 : ℚ) / 576460752303423488, (27239059 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state20, box20⟩

end ABCFlow.Leg3Tangent.Q0
