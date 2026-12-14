/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-9022884073 : ℚ) / 288230376151711744, (36091535743 : ℚ) / 1152921504606846976⟩, ⟨(-41700469529 : ℚ) / 1152921504606846976, (20850234757 : ℚ) / 576460752303423488⟩, ⟨(-17397113905 : ℚ) / 576460752303423488, (34794227807 : ℚ) / 1152921504606846976⟩], ![⟨(-306584487313 : ℚ) / 1152921504606846976, (153292243565 : ℚ) / 576460752303423488⟩, ⟨(-9499781587 : ℚ) / 36028797018963968, (75998252693 : ℚ) / 288230376151711744⟩, ⟨(-252143043315 : ℚ) / 1152921504606846976, (252143043309 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state74, box74⟩

end ABCFlow.Leg8Tangent.Q2
