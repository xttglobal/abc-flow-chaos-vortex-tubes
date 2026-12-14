/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State170
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box170 : Fin 2 → JetChecker.Box := ![![⟨(-856851202323 : ℚ) / 576460752303423488, (856851204005 : ℚ) / 576460752303423488⟩, ⟨(-144579108641 : ℚ) / 144115188075855872, (578316434613 : ℚ) / 576460752303423488⟩, ⟨(-29022061029 : ℚ) / 36028797018963968, (928705952941 : ℚ) / 1152921504606846976⟩], ![⟨(-3914152722757 : ℚ) / 288230376151711744, (15656610890439 : ℚ) / 1152921504606846976⟩, ⟨(-6128621109243 : ℚ) / 1152921504606846976, (6128621109235 : ℚ) / 1152921504606846976⟩, ⟨(-1141002945617 : ℚ) / 288230376151711744, (4564011782467 : ℚ) / 1152921504606846976⟩]]

def state170 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state170, box170⟩

end ABCFlow.Leg6Tangent.Q0
