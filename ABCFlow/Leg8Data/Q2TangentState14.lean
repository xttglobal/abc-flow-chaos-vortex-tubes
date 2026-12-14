/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-326225 : ℚ) / 1152921504606846976, (326225 : ℚ) / 1152921504606846976⟩, ⟨(-28393 : ℚ) / 144115188075855872, (113571 : ℚ) / 576460752303423488⟩, ⟨(-57467 : ℚ) / 576460752303423488, (114935 : ℚ) / 1152921504606846976⟩], ![⟨(-71961625 : ℚ) / 1152921504606846976, (35980817 : ℚ) / 576460752303423488⟩, ⟨(-50237347 : ℚ) / 1152921504606846976, (25118671 : ℚ) / 576460752303423488⟩, ⟨(-25474613 : ℚ) / 1152921504606846976, (12737307 : ℚ) / 576460752303423488⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state14, box14⟩

end ABCFlow.Leg8Tangent.Q2
