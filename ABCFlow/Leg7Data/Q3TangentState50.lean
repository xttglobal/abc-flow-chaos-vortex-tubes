/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-116940617 : ℚ) / 288230376151711744, (467762323 : ℚ) / 1152921504606846976⟩, ⟨(-104331941 : ℚ) / 1152921504606846976, (104331935 : ℚ) / 1152921504606846976⟩, ⟨(-89699919 : ℚ) / 1152921504606846976, (44849961 : ℚ) / 576460752303423488⟩], ![⟨(-38059881379 : ℚ) / 1152921504606846976, (38059881889 : ℚ) / 1152921504606846976⟩, ⟨(-2546517009 : ℚ) / 1152921504606846976, (2546517017 : ℚ) / 1152921504606846976⟩, ⟨(-767748787 : ℚ) / 576460752303423488, (383874393 : ℚ) / 288230376151711744⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state50, box50⟩

end ABCFlow.Leg7Tangent.Q3
