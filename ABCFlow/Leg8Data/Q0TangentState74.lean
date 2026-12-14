/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-35849545497 : ℚ) / 1152921504606846976, (8962386315 : ℚ) / 288230376151711744⟩, ⟨(-20641229623 : ℚ) / 576460752303423488, (5160307405 : ℚ) / 144115188075855872⟩, ⟨(-8632288793 : ℚ) / 288230376151711744, (1079036099 : ℚ) / 36028797018963968⟩], ![⟨(-151965822467 : ℚ) / 576460752303423488, (303931646279 : ℚ) / 1152921504606846976⟩, ⟨(-150086494709 : ℚ) / 576460752303423488, (300172989431 : ℚ) / 1152921504606846976⟩, ⟨(-249569908177 : ℚ) / 1152921504606846976, (249569908177 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state74, box74⟩

end ABCFlow.Leg8Tangent.Q0
