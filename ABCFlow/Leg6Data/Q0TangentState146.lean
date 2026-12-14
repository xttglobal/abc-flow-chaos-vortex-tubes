/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State146
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box146 : Fin 2 → JetChecker.Box := ![![⟨(-174098156139 : ℚ) / 144115188075855872, (696392626423 : ℚ) / 576460752303423488⟩, ⟨(-69305086413 : ℚ) / 288230376151711744, (277220345749 : ℚ) / 1152921504606846976⟩, ⟨(-83657435773 : ℚ) / 576460752303423488, (167314871555 : ℚ) / 1152921504606846976⟩], ![⟨(-14803119660167 : ℚ) / 1152921504606846976, (14803119659507 : ℚ) / 1152921504606846976⟩, ⟨(-1818023340081 : ℚ) / 1152921504606846976, (1818023340077 : ℚ) / 1152921504606846976⟩, ⟨(-1046756921747 : ℚ) / 1152921504606846976, (1046756921745 : ℚ) / 1152921504606846976⟩]]

def state146 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state146, box146⟩

end ABCFlow.Leg6Tangent.Q0
