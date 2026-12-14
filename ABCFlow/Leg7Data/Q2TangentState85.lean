/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-130766949883 : ℚ) / 576460752303423488, (261533901607 : ℚ) / 1152921504606846976⟩, ⟨(-25008287223 : ℚ) / 288230376151711744, (100033148897 : ℚ) / 1152921504606846976⟩, ⟨(-89169126939 : ℚ) / 1152921504606846976, (22292281735 : ℚ) / 288230376151711744⟩], ![⟨(-2087818595365 : ℚ) / 1152921504606846976, (2087818597307 : ℚ) / 1152921504606846976⟩, ⟨(-23882645099 : ℚ) / 36028797018963968, (382122321575 : ℚ) / 576460752303423488⟩, ⟨(-680495834845 : ℚ) / 1152921504606846976, (680495834873 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state85, box85⟩

end ABCFlow.Leg7Tangent.Q2
