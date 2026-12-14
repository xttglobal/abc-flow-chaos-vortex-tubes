/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-271281175883 : ℚ) / 576460752303423488, (67820294297 : ℚ) / 144115188075855872⟩, ⟨(-200113833693 : ℚ) / 576460752303423488, (400227667385 : ℚ) / 1152921504606846976⟩, ⟨(-252223625167 : ℚ) / 1152921504606846976, (252223625167 : ℚ) / 1152921504606846976⟩], ![⟨(-2047229935523 : ℚ) / 576460752303423488, (2047229936909 : ℚ) / 576460752303423488⟩, ⟨(-2632642164591 : ℚ) / 1152921504606846976, (2632642164555 : ℚ) / 1152921504606846976⟩, ⟨(-783916253519 : ℚ) / 576460752303423488, (1567832507061 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state108, box108⟩

end ABCFlow.Leg7Tangent.Q2
