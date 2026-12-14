/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-1211169 : ℚ) / 1152921504606846976, (1211169 : ℚ) / 1152921504606846976⟩, ⟨(-970149 : ℚ) / 1152921504606846976, (242539 : ℚ) / 288230376151711744⟩, ⟨(-46197 : ℚ) / 288230376151711744, (184789 : ℚ) / 1152921504606846976⟩], ![⟨(-157175195 : ℚ) / 576460752303423488, (157175195 : ℚ) / 576460752303423488⟩, ⟨(-251476631 : ℚ) / 1152921504606846976, (251476615 : ℚ) / 1152921504606846976⟩, ⟨(-2731059 : ℚ) / 72057594037927936, (21848471 : ℚ) / 576460752303423488⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state24, box24⟩

end ABCFlow.Leg3Tangent.Q3
