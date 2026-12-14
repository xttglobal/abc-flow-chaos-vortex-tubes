/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-5325179 : ℚ) / 1152921504606846976, (5325165 : ℚ) / 1152921504606846976⟩, ⟨(-3459693 : ℚ) / 1152921504606846976, (3459677 : ℚ) / 1152921504606846976⟩, ⟨(-460187 : ℚ) / 576460752303423488, (460187 : ℚ) / 576460752303423488⟩], ![⟨(-556938119 : ℚ) / 576460752303423488, (556938113 : ℚ) / 576460752303423488⟩, ⟨(-336943005 : ℚ) / 576460752303423488, (673886007 : ℚ) / 1152921504606846976⟩, ⟨(-16363073 : ℚ) / 144115188075855872, (16363073 : ℚ) / 144115188075855872⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state31, box31⟩

end ABCFlow.Leg2Tangent.Q1
