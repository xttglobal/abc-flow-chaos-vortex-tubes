/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-2903719261 : ℚ) / 576460752303423488, (2903720745 : ℚ) / 576460752303423488⟩, ⟨(-723509761 : ℚ) / 288230376151711744, (1447019529 : ℚ) / 576460752303423488⟩, ⟨(-2693532077 : ℚ) / 1152921504606846976, (2693532077 : ℚ) / 1152921504606846976⟩], ![⟨(-190392126573 : ℚ) / 1152921504606846976, (190392129649 : ℚ) / 1152921504606846976⟩, ⟨(-28024060109 : ℚ) / 1152921504606846976, (14012030059 : ℚ) / 576460752303423488⟩, ⟨(-25527190289 : ℚ) / 1152921504606846976, (12763595145 : ℚ) / 576460752303423488⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state60, box60⟩

end ABCFlow.Leg7Tangent.Q2
