/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-388389126679 : ℚ) / 1152921504606846976, (24274320341 : ℚ) / 72057594037927936⟩, ⟨(-221161502899 : ℚ) / 1152921504606846976, (221161502887 : ℚ) / 1152921504606846976⟩, ⟨(-107096040673 : ℚ) / 1152921504606846976, (13387005085 : ℚ) / 144115188075855872⟩], ![⟨(-3275543301061 : ℚ) / 1152921504606846976, (3275543300209 : ℚ) / 1152921504606846976⟩, ⟨(-1605532933221 : ℚ) / 1152921504606846976, (802766466603 : ℚ) / 576460752303423488⟩, ⟨(-733893493563 : ℚ) / 1152921504606846976, (733893493565 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state105, box105⟩

end ABCFlow.Leg2Tangent.Q1
