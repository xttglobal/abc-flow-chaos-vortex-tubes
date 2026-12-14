/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-12924159 : ℚ) / 1152921504606846976, (12924129 : ℚ) / 1152921504606846976⟩, ⟨(-6222213 : ℚ) / 1152921504606846976, (6222197 : ℚ) / 1152921504606846976⟩, ⟨(-2087551 : ℚ) / 1152921504606846976, (1043775 : ℚ) / 576460752303423488⟩], ![⟨(-2123859185 : ℚ) / 1152921504606846976, (530964795 : ℚ) / 288230376151711744⟩, ⟨(-221622817 : ℚ) / 288230376151711744, (886491245 : ℚ) / 1152921504606846976⟩, ⟨(-199042777 : ℚ) / 1152921504606846976, (99521389 : ℚ) / 576460752303423488⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state34, box34⟩

end ABCFlow.Leg8Tangent.Q2
