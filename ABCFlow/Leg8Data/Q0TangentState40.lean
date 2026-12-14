/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-12893705 : ℚ) / 288230376151711744, (51574783 : ℚ) / 1152921504606846976⟩, ⟨(-222583 : ℚ) / 18014398509481984, (7122653 : ℚ) / 576460752303423488⟩, ⟨(-7767697 : ℚ) / 1152921504606846976, (3883849 : ℚ) / 576460752303423488⟩], ![⟨(-3279055801 : ℚ) / 576460752303423488, (1639527953 : ℚ) / 288230376151711744⟩, ⟨(-148536801 : ℚ) / 144115188075855872, (594147215 : ℚ) / 576460752303423488⟩, ⟨(-96064205 : ℚ) / 288230376151711744, (96064205 : ℚ) / 288230376151711744⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state40, box40⟩

end ABCFlow.Leg8Tangent.Q0
