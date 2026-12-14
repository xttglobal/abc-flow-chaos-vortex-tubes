/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-18106654839 : ℚ) / 576460752303423488, (36213309845 : ℚ) / 1152921504606846976⟩, ⟨(-41911502859 : ℚ) / 1152921504606846976, (41911502869 : ℚ) / 1152921504606846976⟩, ⟨(-8731946987 : ℚ) / 288230376151711744, (17463893973 : ℚ) / 576460752303423488⟩], ![⟨(-307920875343 : ℚ) / 1152921504606846976, (307920875603 : ℚ) / 1152921504606846976⟩, ⟨(-152961772803 : ℚ) / 576460752303423488, (152961772807 : ℚ) / 576460752303423488⟩, ⟨(-253440719671 : ℚ) / 1152921504606846976, (126720359839 : ℚ) / 576460752303423488⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state74, box74⟩

end ABCFlow.Leg8Tangent.Q3
