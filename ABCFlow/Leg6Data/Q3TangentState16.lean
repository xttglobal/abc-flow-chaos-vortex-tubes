/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-542921 : ℚ) / 1152921504606846976, (542919 : ℚ) / 1152921504606846976⟩, ⟨(-775705 : ℚ) / 1152921504606846976, (775715 : ℚ) / 1152921504606846976⟩, ⟨(-213245 : ℚ) / 1152921504606846976, (53311 : ℚ) / 288230376151711744⟩], ![⟨(-713525 : ℚ) / 144115188075855872, (2854101 : ℚ) / 576460752303423488⟩, ⟨(-2015031 : ℚ) / 288230376151711744, (4030063 : ℚ) / 576460752303423488⟩, ⟨(-1202659 : ℚ) / 576460752303423488, (2405317 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state16, box16⟩

end ABCFlow.Leg6Tangent.Q3
