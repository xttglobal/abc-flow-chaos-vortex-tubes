/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-6358047 : ℚ) / 1152921504606846976, (3179037 : ℚ) / 576460752303423488⟩, ⟨(-3740321 : ℚ) / 1152921504606846976, (1870159 : ℚ) / 576460752303423488⟩, ⟨(-268059 : ℚ) / 288230376151711744, (536117 : ℚ) / 576460752303423488⟩], ![⟨(-1381736129 : ℚ) / 1152921504606846976, (690868075 : ℚ) / 576460752303423488⟩, ⟨(-370666759 : ℚ) / 576460752303423488, (92666691 : ℚ) / 144115188075855872⟩, ⟨(-586871 : ℚ) / 4503599627370496, (75119487 : ℚ) / 576460752303423488⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state32, box32⟩

end ABCFlow.Leg3Tangent.Q1
