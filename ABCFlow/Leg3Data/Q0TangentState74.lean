/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-6282557027 : ℚ) / 288230376151711744, (25130227907 : ℚ) / 1152921504606846976⟩, ⟨(-14507785211 : ℚ) / 576460752303423488, (29015570413 : ℚ) / 1152921504606846976⟩, ⟨(-24238239299 : ℚ) / 1152921504606846976, (24238239305 : ℚ) / 1152921504606846976⟩], ![⟨(-268781670647 : ℚ) / 1152921504606846976, (268781671341 : ℚ) / 1152921504606846976⟩, ⟨(-261224734301 : ℚ) / 1152921504606846976, (16326545895 : ℚ) / 72057594037927936⟩, ⟨(-216840488677 : ℚ) / 1152921504606846976, (216840488677 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state74, box74⟩

end ABCFlow.Leg3Tangent.Q0
