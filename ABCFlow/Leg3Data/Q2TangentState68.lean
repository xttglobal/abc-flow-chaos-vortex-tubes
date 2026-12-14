/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-2803034255 : ℚ) / 288230376151711744, (11212135535 : ℚ) / 1152921504606846976⟩, ⟨(-7007457985 : ℚ) / 576460752303423488, (14014915961 : ℚ) / 1152921504606846976⟩, ⟨(-12809607149 : ℚ) / 1152921504606846976, (6404803575 : ℚ) / 576460752303423488⟩], ![⟨(-92932528111 : ℚ) / 576460752303423488, (185865056403 : ℚ) / 1152921504606846976⟩, ⟨(-31986308905 : ℚ) / 288230376151711744, (63972617807 : ℚ) / 576460752303423488⟩, ⟨(-58100634395 : ℚ) / 576460752303423488, (58100634395 : ℚ) / 576460752303423488⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state68, box68⟩

end ABCFlow.Leg3Tangent.Q2
