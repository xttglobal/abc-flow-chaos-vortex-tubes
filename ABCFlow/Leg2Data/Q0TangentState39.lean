/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-35869501 : ℚ) / 1152921504606846976, (35869473 : ℚ) / 1152921504606846976⟩, ⟨(-20677 : ℚ) / 2251799813685248, (5293303 : ℚ) / 576460752303423488⟩, ⟨(-5364995 : ℚ) / 1152921504606846976, (5364997 : ℚ) / 1152921504606846976⟩], ![⟨(-5457359523 : ℚ) / 1152921504606846976, (5457359545 : ℚ) / 1152921504606846976⟩, ⟨(-558879817 : ℚ) / 576460752303423488, (558879817 : ℚ) / 576460752303423488⟩, ⟨(-337954065 : ℚ) / 1152921504606846976, (168977033 : ℚ) / 576460752303423488⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state39, box39⟩

end ABCFlow.Leg2Tangent.Q0
