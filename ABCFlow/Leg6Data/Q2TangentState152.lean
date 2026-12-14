/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State152
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box152 : Fin 2 → JetChecker.Box := ![![⟨(-2936122555615 : ℚ) / 1152921504606846976, (2936122564933 : ℚ) / 1152921504606846976⟩, ⟨(-147011797343 : ℚ) / 576460752303423488, (294023594751 : ℚ) / 1152921504606846976⟩, ⟨(-139689060141 : ℚ) / 1152921504606846976, (139689060137 : ℚ) / 1152921504606846976⟩], ![⟨(-7598473206733 : ℚ) / 288230376151711744, (30393892832571 : ℚ) / 1152921504606846976⟩, ⟨(-1875744843881 : ℚ) / 1152921504606846976, (1875744843921 : ℚ) / 1152921504606846976⟩, ⟨(-424403659651 : ℚ) / 576460752303423488, (106100914913 : ℚ) / 144115188075855872⟩]]

def state152 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state152, box152⟩

end ABCFlow.Leg6Tangent.Q2
