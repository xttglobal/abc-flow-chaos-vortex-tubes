/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-73218777063 : ℚ) / 1152921504606846976, (73218776867 : ℚ) / 1152921504606846976⟩, ⟨(-505559969 : ℚ) / 18014398509481984, (16177919003 : ℚ) / 576460752303423488⟩, ⟨(-12768729903 : ℚ) / 288230376151711744, (12768729907 : ℚ) / 288230376151711744⟩], ![⟨(-348903070543 : ℚ) / 576460752303423488, (348903070885 : ℚ) / 576460752303423488⟩, ⟨(-72458448643 : ℚ) / 288230376151711744, (289833794579 : ℚ) / 1152921504606846976⟩, ⟨(-228167952441 : ℚ) / 576460752303423488, (456335904883 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state80, box80⟩

end ABCFlow.Leg3Tangent.Q0
