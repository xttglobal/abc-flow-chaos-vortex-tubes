/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-8374605 : ℚ) / 1152921504606846976, (8374601 : ℚ) / 1152921504606846976⟩, ⟨(-5677993 : ℚ) / 1152921504606846976, (5677985 : ℚ) / 1152921504606846976⟩, ⟨(-1347887 : ℚ) / 576460752303423488, (1347887 : ℚ) / 576460752303423488⟩], ![⟨(-119126819 : ℚ) / 1152921504606846976, (59563411 : ℚ) / 576460752303423488⟩, ⟨(-5126231 : ℚ) / 72057594037927936, (82019691 : ℚ) / 1152921504606846976⟩, ⟨(-5678483 : ℚ) / 144115188075855872, (5678483 : ℚ) / 144115188075855872⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state24, box24⟩

end ABCFlow.Leg6Tangent.Q2
