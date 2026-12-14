/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-700348422097 : ℚ) / 1152921504606846976, (700348416285 : ℚ) / 1152921504606846976⟩, ⟨(-167748111463 : ℚ) / 576460752303423488, (335496222935 : ℚ) / 1152921504606846976⟩, ⟨(-147275860005 : ℚ) / 1152921504606846976, (147275859999 : ℚ) / 1152921504606846976⟩], ![⟨(-5372706028353 : ℚ) / 1152921504606846976, (5372706028981 : ℚ) / 1152921504606846976⟩, ⟨(-2227924770363 : ℚ) / 1152921504606846976, (2227924770357 : ℚ) / 1152921504606846976⟩, ⟨(-460989750765 : ℚ) / 576460752303423488, (460989750767 : ℚ) / 576460752303423488⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state105, box105⟩

end ABCFlow.Leg7Tangent.Q1
