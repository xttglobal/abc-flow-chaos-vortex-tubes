/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-106033171559 : ℚ) / 288230376151711744, (106033170803 : ℚ) / 288230376151711744⟩, ⟨(-64264914059 : ℚ) / 1152921504606846976, (32132457027 : ℚ) / 576460752303423488⟩, ⟨(-9575355221 : ℚ) / 288230376151711744, (19150710443 : ℚ) / 576460752303423488⟩], ![⟨(-1983773708301 : ℚ) / 576460752303423488, (123985856779 : ℚ) / 36028797018963968⟩, ⟨(-571567955417 : ℚ) / 1152921504606846976, (571567955411 : ℚ) / 1152921504606846976⟩, ⟨(-42333240573 : ℚ) / 144115188075855872, (338665924587 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state92, box92⟩

end ABCFlow.Leg3Tangent.Q2
