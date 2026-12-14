/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State175
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box175 : Fin 2 → JetChecker.Box := ![![⟨(-2198281122699 : ℚ) / 1152921504606846976, (2198281124911 : ℚ) / 1152921504606846976⟩, ⟨(-1959331920927 : ℚ) / 1152921504606846976, (244916490125 : ℚ) / 144115188075855872⟩, ⟨(-2293491738017 : ℚ) / 1152921504606846976, (1146745869025 : ℚ) / 576460752303423488⟩], ![⟨(-7816077821297 : ℚ) / 576460752303423488, (15632155642209 : ℚ) / 1152921504606846976⟩, ⟨(-10011112527897 : ℚ) / 1152921504606846976, (10011112527891 : ℚ) / 1152921504606846976⟩, ⟨(-1407120016467 : ℚ) / 144115188075855872, (2814240032933 : ℚ) / 288230376151711744⟩]]

def state175 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state175, box175⟩

end ABCFlow.Leg6Tangent.Q0
