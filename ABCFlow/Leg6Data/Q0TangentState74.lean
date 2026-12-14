/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-576262225 : ℚ) / 288230376151711744, (2305048831 : ℚ) / 1152921504606846976⟩, ⟨(-785633539 : ℚ) / 1152921504606846976, (392816771 : ℚ) / 576460752303423488⟩, ⟨(-789864111 : ℚ) / 1152921504606846976, (394932049 : ℚ) / 576460752303423488⟩], ![⟨(-58434234849 : ℚ) / 1152921504606846976, (29217117383 : ℚ) / 576460752303423488⟩, ⟨(-12559544391 : ℚ) / 1152921504606846976, (12559544387 : ℚ) / 1152921504606846976⟩, ⟨(-12653702645 : ℚ) / 1152921504606846976, (12653702643 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state74, box74⟩

end ABCFlow.Leg6Tangent.Q0
