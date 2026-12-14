/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-6639513347 : ℚ) / 576460752303423488, (13279030047 : ℚ) / 1152921504606846976⟩, ⟨(-4746934905 : ℚ) / 576460752303423488, (2373467455 : ℚ) / 288230376151711744⟩, ⟨(-10096890193 : ℚ) / 1152921504606846976, (10096890195 : ℚ) / 1152921504606846976⟩], ![⟨(-268340643039 : ℚ) / 1152921504606846976, (134170323257 : ℚ) / 576460752303423488⟩, ⟨(-39710021771 : ℚ) / 576460752303423488, (39710021775 : ℚ) / 576460752303423488⟩, ⟨(-20915662777 : ℚ) / 288230376151711744, (83662651109 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state64, box64⟩

end ABCFlow.Leg7Tangent.Q2
