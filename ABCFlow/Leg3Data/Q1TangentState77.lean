/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-45604152561 : ℚ) / 1152921504606846976, (45604153027 : ℚ) / 1152921504606846976⟩, ⟨(-14894323913 : ℚ) / 576460752303423488, (14894323913 : ℚ) / 576460752303423488⟩, ⟨(-9557852653 : ℚ) / 288230376151711744, (19115705307 : ℚ) / 576460752303423488⟩], ![⟨(-447951954201 : ℚ) / 1152921504606846976, (447951954681 : ℚ) / 1152921504606846976⟩, ⟨(-133940014335 : ℚ) / 576460752303423488, (523203181 : ℚ) / 2251799813685248⟩, ⟨(-342172672075 : ℚ) / 1152921504606846976, (342172672075 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state77, box77⟩

end ABCFlow.Leg3Tangent.Q1
