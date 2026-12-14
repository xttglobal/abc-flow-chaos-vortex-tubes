/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-665129443 : ℚ) / 144115188075855872, (5321032317 : ℚ) / 1152921504606846976⟩, ⟨(-1364236473 : ℚ) / 576460752303423488, (2728472939 : ℚ) / 1152921504606846976⟩, ⟨(-2826651695 : ℚ) / 1152921504606846976, (2826651695 : ℚ) / 1152921504606846976⟩], ![⟨(-193401588651 : ℚ) / 1152921504606846976, (193401590769 : ℚ) / 1152921504606846976⟩, ⟨(-27687662277 : ℚ) / 1152921504606846976, (13843831139 : ℚ) / 576460752303423488⟩, ⟨(-28211306431 : ℚ) / 1152921504606846976, (14105653215 : ℚ) / 576460752303423488⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state61, box61⟩

end ABCFlow.Leg4Tangent.Q3
