/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-44183185 : ℚ) / 2251799813685248, (5655447697 : ℚ) / 288230376151711744⟩, ⟨(-2896947669 : ℚ) / 144115188075855872, (23175581597 : ℚ) / 1152921504606846976⟩, ⟨(-65523769 : ℚ) / 288230376151711744, (262095073 : ℚ) / 1152921504606846976⟩], ![⟨(-191795170283 : ℚ) / 576460752303423488, (383590340493 : ℚ) / 1152921504606846976⟩, ⟨(-185145646331 : ℚ) / 576460752303423488, (370291292659 : ℚ) / 1152921504606846976⟩, ⟨(-4058632067 : ℚ) / 1152921504606846976, (4058632065 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state99, box99⟩

end ABCFlow.Leg6Tangent.Q0
