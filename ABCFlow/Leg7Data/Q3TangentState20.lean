/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-352337 : ℚ) / 576460752303423488, (704675 : ℚ) / 1152921504606846976⟩, ⟨(-141209 : ℚ) / 288230376151711744, (282415 : ℚ) / 576460752303423488⟩, ⟨(-125203 : ℚ) / 1152921504606846976, (31301 : ℚ) / 288230376151711744⟩], ![⟨(-79288385 : ℚ) / 576460752303423488, (79288387 : ℚ) / 576460752303423488⟩, ⟨(-63581173 : ℚ) / 576460752303423488, (127162353 : ℚ) / 1152921504606846976⟩, ⟨(-6812865 : ℚ) / 288230376151711744, (13625731 : ℚ) / 576460752303423488⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state20, box20⟩

end ABCFlow.Leg7Tangent.Q3
