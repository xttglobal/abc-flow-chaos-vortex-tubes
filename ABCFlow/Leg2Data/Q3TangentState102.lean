/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-32564773727 : ℚ) / 72057594037927936, (260518189825 : ℚ) / 576460752303423488⟩, ⟨(-80536498881 : ℚ) / 576460752303423488, (1258382795 : ℚ) / 9007199254740992⟩, ⟨(-1047205311 : ℚ) / 18014398509481984, (67021139907 : ℚ) / 1152921504606846976⟩], ![⟨(-4462766522967 : ℚ) / 1152921504606846976, (4462766520809 : ℚ) / 1152921504606846976⟩, ⟨(-1196940979027 : ℚ) / 1152921504606846976, (598470489519 : ℚ) / 576460752303423488⟩, ⟨(-470174063869 : ℚ) / 1152921504606846976, (470174063863 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state102, box102⟩

end ABCFlow.Leg2Tangent.Q3
