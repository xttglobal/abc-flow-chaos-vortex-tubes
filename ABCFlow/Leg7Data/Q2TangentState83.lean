/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-47799693155 : ℚ) / 288230376151711744, (95599387033 : ℚ) / 576460752303423488⟩, ⟨(-81650556867 : ℚ) / 1152921504606846976, (81650556873 : ℚ) / 1152921504606846976⟩, ⟨(-95311325293 : ℚ) / 1152921504606846976, (95311325295 : ℚ) / 1152921504606846976⟩], ![⟨(-1531560468453 : ℚ) / 1152921504606846976, (765780234987 : ℚ) / 576460752303423488⟩, ⟨(-624393426565 : ℚ) / 1152921504606846976, (312196713277 : ℚ) / 576460752303423488⟩, ⟨(-11371261281 : ℚ) / 18014398509481984, (181940180503 : ℚ) / 288230376151711744⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state83, box83⟩

end ABCFlow.Leg7Tangent.Q2
