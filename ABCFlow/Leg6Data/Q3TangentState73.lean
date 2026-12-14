/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-2340210589 : ℚ) / 1152921504606846976, (2340210439 : ℚ) / 1152921504606846976⟩, ⟨(-43177191 : ℚ) / 72057594037927936, (690835059 : ℚ) / 1152921504606846976⟩, ⟨(-366653473 : ℚ) / 576460752303423488, (733306945 : ℚ) / 1152921504606846976⟩], ![⟨(-30556682019 : ℚ) / 576460752303423488, (61113364081 : ℚ) / 1152921504606846976⟩, ⟨(-5537341411 : ℚ) / 576460752303423488, (5537341411 : ℚ) / 576460752303423488⟩, ⟨(-5893784999 : ℚ) / 576460752303423488, (11787569997 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state73, box73⟩

end ABCFlow.Leg6Tangent.Q3
