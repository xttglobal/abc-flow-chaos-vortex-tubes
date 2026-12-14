/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State171
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box171 : Fin 2 → JetChecker.Box := ![![⟨(-206308277141 : ℚ) / 144115188075855872, (206308277519 : ℚ) / 144115188075855872⟩, ⟨(-1185294097815 : ℚ) / 1152921504606846976, (1185294097911 : ℚ) / 1152921504606846976⟩, ⟨(-1138675868623 : ℚ) / 1152921504606846976, (1138675868639 : ℚ) / 1152921504606846976⟩], ![⟨(-7311771740277 : ℚ) / 576460752303423488, (14623543480025 : ℚ) / 1152921504606846976⟩, ⟨(-6260543707097 : ℚ) / 1152921504606846976, (3130271853545 : ℚ) / 576460752303423488⟩, ⟨(-2796661498925 : ℚ) / 576460752303423488, (5593322997849 : ℚ) / 1152921504606846976⟩]]

def state171 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state171, box171⟩

end ABCFlow.Leg6Tangent.Q0
