/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-41507893 : ℚ) / 1152921504606846976, (41507863 : ℚ) / 1152921504606846976⟩, ⟨(-352855 : ℚ) / 36028797018963968, (11291347 : ℚ) / 1152921504606846976⟩, ⟨(-1541987 : ℚ) / 288230376151711744, (6167949 : ℚ) / 1152921504606846976⟩], ![⟨(-6497132637 : ℚ) / 1152921504606846976, (812141593 : ℚ) / 144115188075855872⟩, ⟨(-1153189301 : ℚ) / 1152921504606846976, (576594659 : ℚ) / 576460752303423488⟩, ⟨(-92698271 : ℚ) / 288230376151711744, (92698271 : ℚ) / 288230376151711744⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state40, box40⟩

end ABCFlow.Leg3Tangent.Q0
