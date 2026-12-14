/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-6840157 : ℚ) / 1152921504606846976, (6840153 : ℚ) / 1152921504606846976⟩, ⟨(-502651 : ℚ) / 144115188075855872, (4021191 : ℚ) / 1152921504606846976⟩, ⟨(-288391 : ℚ) / 288230376151711744, (1153563 : ℚ) / 1152921504606846976⟩], ![⟨(-691787289 : ℚ) / 576460752303423488, (1383574587 : ℚ) / 1152921504606846976⟩, ⟨(-370834069 : ℚ) / 576460752303423488, (741668141 : ℚ) / 1152921504606846976⟩, ⟨(-75178555 : ℚ) / 576460752303423488, (18794639 : ℚ) / 144115188075855872⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state32, box32⟩

end ABCFlow.Leg2Tangent.Q0
