/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-66540531 : ℚ) / 1152921504606846976, (16635129 : ℚ) / 288230376151711744⟩, ⟨(-55989699 : ℚ) / 1152921504606846976, (6998711 : ℚ) / 144115188075855872⟩, ⟨(-35743841 : ℚ) / 1152921504606846976, (17871921 : ℚ) / 576460752303423488⟩], ![⟨(-1803431661 : ℚ) / 1152921504606846976, (901715837 : ℚ) / 576460752303423488⟩, ⟨(-805983727 : ℚ) / 576460752303423488, (1611967499 : ℚ) / 1152921504606846976⟩, ⟨(-1089138997 : ℚ) / 1152921504606846976, (544569499 : ℚ) / 576460752303423488⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state36, box36⟩

end ABCFlow.Leg6Tangent.Q1
