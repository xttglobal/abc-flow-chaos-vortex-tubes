/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-85816169 : ℚ) / 1152921504606846976, (85816113 : ℚ) / 1152921504606846976⟩, ⟨(-4809913 : ℚ) / 288230376151711744, (4809909 : ℚ) / 288230376151711744⟩, ⟨(-3249445 : ℚ) / 288230376151711744, (3249445 : ℚ) / 288230376151711744⟩], ![⟨(-341102675 : ℚ) / 36028797018963968, (1364410705 : ℚ) / 144115188075855872⟩, ⟨(-1272861169 : ℚ) / 1152921504606846976, (636430585 : ℚ) / 576460752303423488⟩, ⟨(-503017469 : ℚ) / 1152921504606846976, (503017469 : ℚ) / 1152921504606846976⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state43, box43⟩

end ABCFlow.Leg2Tangent.Q0
