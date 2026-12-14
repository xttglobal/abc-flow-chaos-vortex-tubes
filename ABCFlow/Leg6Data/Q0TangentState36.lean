/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-66563691 : ℚ) / 1152921504606846976, (66563689 : ℚ) / 1152921504606846976⟩, ⟨(-1750417 : ℚ) / 36028797018963968, (28006671 : ℚ) / 576460752303423488⟩, ⟨(-17879127 : ℚ) / 576460752303423488, (8939563 : ℚ) / 288230376151711744⟩], ![⟨(-902190283 : ℚ) / 576460752303423488, (1804380543 : ℚ) / 1152921504606846976⟩, ⟨(-1612991037 : ℚ) / 1152921504606846976, (1612991019 : ℚ) / 1152921504606846976⟩, ⟨(-136229065 : ℚ) / 144115188075855872, (272458129 : ℚ) / 288230376151711744⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state36, box36⟩

end ABCFlow.Leg6Tangent.Q0
