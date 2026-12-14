/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-178267 : ℚ) / 1152921504606846976, (22283 : ℚ) / 144115188075855872⟩, ⟨(-2067 : ℚ) / 18014398509481984, (132291 : ℚ) / 1152921504606846976⟩, ⟨(-44081 : ℚ) / 576460752303423488, (44081 : ℚ) / 576460752303423488⟩], ![⟨(-1508649 : ℚ) / 36028797018963968, (48276769 : ℚ) / 1152921504606846976⟩, ⟨(-35952051 : ℚ) / 1152921504606846976, (17976023 : ℚ) / 576460752303423488⟩, ⟨(-6007517 : ℚ) / 288230376151711744, (12015033 : ℚ) / 576460752303423488⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state12, box12⟩

end ABCFlow.Leg3Tangent.Q3
