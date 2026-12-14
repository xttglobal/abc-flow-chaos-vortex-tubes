/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-35195 : ℚ) / 288230376151711744, (70389 : ℚ) / 576460752303423488⟩, ⟨(-55643 : ℚ) / 576460752303423488, (111289 : ℚ) / 1152921504606846976⟩, ⟨(-40121 : ℚ) / 576460752303423488, (40121 : ℚ) / 576460752303423488⟩], ![⟨(-9516129 : ℚ) / 288230376151711744, (38064517 : ℚ) / 1152921504606846976⟩, ⟨(-30211157 : ℚ) / 1152921504606846976, (30211153 : ℚ) / 1152921504606846976⟩, ⟨(-2731301 : ℚ) / 144115188075855872, (10925203 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state11, box11⟩

end ABCFlow.Leg3Tangent.Q3
