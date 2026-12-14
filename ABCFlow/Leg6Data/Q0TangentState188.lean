/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State188
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box188 : Fin 2 → JetChecker.Box := ![![⟨(-22353882484163 : ℚ) / 1152921504606846976, (11176941244619 : ℚ) / 576460752303423488⟩, ⟨(-2604404673461 : ℚ) / 1152921504606846976, (2604404673473 : ℚ) / 1152921504606846976⟩, ⟨(-194144872449 : ℚ) / 144115188075855872, (776579489809 : ℚ) / 576460752303423488⟩], ![⟨(-121785413898445 : ℚ) / 1152921504606846976, (121785413897565 : ℚ) / 1152921504606846976⟩, ⟨(-6464564242121 : ℚ) / 576460752303423488, (12929128484241 : ℚ) / 1152921504606846976⟩, ⟨(-7590462525625 : ℚ) / 1152921504606846976, (3795231262811 : ℚ) / 576460752303423488⟩]]

def state188 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state188, box188⟩

end ABCFlow.Leg6Tangent.Q0
