/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-1817600365 : ℚ) / 288230376151711744, (7270401335 : ℚ) / 1152921504606846976⟩, ⟨(-4391013469 : ℚ) / 576460752303423488, (4391013467 : ℚ) / 576460752303423488⟩, ⟨(-265102997 : ℚ) / 576460752303423488, (530205995 : ℚ) / 1152921504606846976⟩], ![⟨(-33432161839 : ℚ) / 288230376151711744, (66864323693 : ℚ) / 576460752303423488⟩, ⟨(-140420149755 : ℚ) / 1152921504606846976, (70210074871 : ℚ) / 576460752303423488⟩, ⟨(-2130063237 : ℚ) / 288230376151711744, (8520252949 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state91, box91⟩

end ABCFlow.Leg6Tangent.Q3
