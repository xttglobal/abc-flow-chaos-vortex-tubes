/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-32935 : ℚ) / 576460752303423488, (65869 : ℚ) / 1152921504606846976⟩, ⟨(-65687 : ℚ) / 1152921504606846976, (32843 : ℚ) / 576460752303423488⟩, ⟨(-47303 : ℚ) / 1152921504606846976, (47303 : ℚ) / 1152921504606846976⟩], ![⟨(-16402213 : ℚ) / 1152921504606846976, (16402211 : ℚ) / 1152921504606846976⟩, ⟨(-16444915 : ℚ) / 1152921504606846976, (16444915 : ℚ) / 1152921504606846976⟩, ⟨(-11866653 : ℚ) / 1152921504606846976, (11866653 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state8, box8⟩

end ABCFlow.Leg2Tangent.Q1
