/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-51071589769 : ℚ) / 1152921504606846976, (25535795107 : ℚ) / 576460752303423488⟩, ⟨(-17850405315 : ℚ) / 576460752303423488, (35700811075 : ℚ) / 1152921504606846976⟩, ⟨(-255913301 : ℚ) / 1152921504606846976, (255913299 : ℚ) / 1152921504606846976⟩], ![⟨(-841768465337 : ℚ) / 1152921504606846976, (210442116405 : ℚ) / 288230376151711744⟩, ⟨(-569935562849 : ℚ) / 1152921504606846976, (569935563091 : ℚ) / 1152921504606846976⟩, ⟨(-3659753907 : ℚ) / 1152921504606846976, (1829876953 : ℚ) / 576460752303423488⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state103, box103⟩

end ABCFlow.Leg6Tangent.Q2
