/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-209092529807 : ℚ) / 576460752303423488, (418185058077 : ℚ) / 1152921504606846976⟩, ⟨(-4323526347 : ℚ) / 72057594037927936, (69176421545 : ℚ) / 1152921504606846976⟩, ⟨(-40449602939 : ℚ) / 1152921504606846976, (40449602943 : ℚ) / 1152921504606846976⟩], ![⟨(-3659470937855 : ℚ) / 1152921504606846976, (3659470936779 : ℚ) / 1152921504606846976⟩, ⟨(-288547639523 : ℚ) / 576460752303423488, (288547639517 : ℚ) / 576460752303423488⟩, ⟨(-335962770141 : ℚ) / 1152921504606846976, (167981385073 : ℚ) / 576460752303423488⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state91, box91⟩

end ABCFlow.Leg2Tangent.Q1
