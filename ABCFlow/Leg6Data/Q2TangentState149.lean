/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State149
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box149 : Fin 2 → JetChecker.Box := ![![⟨(-256592762671 : ℚ) / 144115188075855872, (2052742108043 : ℚ) / 1152921504606846976⟩, ⟨(-70828451121 : ℚ) / 288230376151711744, (283313804561 : ℚ) / 1152921504606846976⟩, ⟨(-68690753791 : ℚ) / 576460752303423488, (137381507577 : ℚ) / 1152921504606846976⟩], ![⟨(-21472953908283 : ℚ) / 1152921504606846976, (10736476956161 : ℚ) / 576460752303423488⟩, ⟨(-459294747259 : ℚ) / 288230376151711744, (918589494541 : ℚ) / 576460752303423488⟩, ⟨(-853988227051 : ℚ) / 1152921504606846976, (213497056763 : ℚ) / 288230376151711744⟩]]

def state149 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state149, box149⟩

end ABCFlow.Leg6Tangent.Q2
