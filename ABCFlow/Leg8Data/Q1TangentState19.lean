/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-317185 : ℚ) / 576460752303423488, (634371 : ℚ) / 1152921504606846976⟩, ⟨(-507949 : ℚ) / 1152921504606846976, (507949 : ℚ) / 1152921504606846976⟩, ⟨(-121071 : ℚ) / 1152921504606846976, (121073 : ℚ) / 1152921504606846976⟩], ![⟨(-69199767 : ℚ) / 576460752303423488, (138399533 : ℚ) / 1152921504606846976⟩, ⟨(-110871715 : ℚ) / 1152921504606846976, (55435859 : ℚ) / 576460752303423488⟩, ⟨(-1605739 : ℚ) / 72057594037927936, (25691823 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state19, box19⟩

end ABCFlow.Leg8Tangent.Q1
