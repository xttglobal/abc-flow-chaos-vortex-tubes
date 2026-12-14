/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-53575 : ℚ) / 36028797018963968, (857205 : ℚ) / 576460752303423488⟩, ⟨(-1366095 : ℚ) / 1152921504606846976, (1366113 : ℚ) / 1152921504606846976⟩, ⟨(-271831 : ℚ) / 1152921504606846976, (33979 : ℚ) / 144115188075855872⟩], ![⟨(-93462797 : ℚ) / 288230376151711744, (186925599 : ℚ) / 576460752303423488⟩, ⟨(-297192935 : ℚ) / 1152921504606846976, (297192949 : ℚ) / 1152921504606846976⟩, ⟨(-27062875 : ℚ) / 576460752303423488, (27062875 : ℚ) / 576460752303423488⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state25, box25⟩

end ABCFlow.Leg7Tangent.Q2
