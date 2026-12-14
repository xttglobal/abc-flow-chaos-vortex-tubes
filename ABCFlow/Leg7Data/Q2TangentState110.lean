/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-244858505235 : ℚ) / 576460752303423488, (489717012545 : ℚ) / 1152921504606846976⟩, ⟨(-437624446793 : ℚ) / 1152921504606846976, (54703055849 : ℚ) / 144115188075855872⟩, ⟨(-372787376573 : ℚ) / 1152921504606846976, (372787376571 : ℚ) / 1152921504606846976⟩], ![⟨(-1812388074821 : ℚ) / 576460752303423488, (3624776151845 : ℚ) / 1152921504606846976⟩, ⟨(-1430316564351 : ℚ) / 576460752303423488, (2860633128669 : ℚ) / 1152921504606846976⟩, ⟨(-144553109245 : ℚ) / 72057594037927936, (1156424873977 : ℚ) / 576460752303423488⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state110, box110⟩

end ABCFlow.Leg7Tangent.Q2
