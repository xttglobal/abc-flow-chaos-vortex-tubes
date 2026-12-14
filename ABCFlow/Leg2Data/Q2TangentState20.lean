/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-323057 : ℚ) / 576460752303423488, (646119 : ℚ) / 1152921504606846976⟩, ⟨(-130991 : ℚ) / 288230376151711744, (523969 : ℚ) / 1152921504606846976⟩, ⟨(-114445 : ℚ) / 1152921504606846976, (28611 : ℚ) / 288230376151711744⟩], ![⟨(-160452467 : ℚ) / 1152921504606846976, (40113117 : ℚ) / 288230376151711744⟩, ⟨(-65106275 : ℚ) / 576460752303423488, (32553137 : ℚ) / 288230376151711744⟩, ⟨(-27286177 : ℚ) / 1152921504606846976, (852693 : ℚ) / 36028797018963968⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state20, box20⟩

end ABCFlow.Leg2Tangent.Q2
