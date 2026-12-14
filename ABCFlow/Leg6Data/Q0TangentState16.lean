/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-542711 : ℚ) / 1152921504606846976, (271355 : ℚ) / 576460752303423488⟩, ⟨(-387879 : ℚ) / 576460752303423488, (775757 : ℚ) / 1152921504606846976⟩, ⟨(-106623 : ℚ) / 576460752303423488, (106623 : ℚ) / 576460752303423488⟩], ![⟨(-5705873 : ℚ) / 1152921504606846976, (2852935 : ℚ) / 576460752303423488⟩, ⟨(-8060311 : ℚ) / 1152921504606846976, (4030151 : ℚ) / 576460752303423488⟩, ⟨(-2405259 : ℚ) / 1152921504606846976, (2405259 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state16, box16⟩

end ABCFlow.Leg6Tangent.Q0
