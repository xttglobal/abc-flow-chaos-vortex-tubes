/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2362263 : ℚ) / 1152921504606846976, (590569 : ℚ) / 288230376151711744⟩, ⟨(-445933 : ℚ) / 288230376151711744, (891871 : ℚ) / 576460752303423488⟩, ⟨(-185513 : ℚ) / 576460752303423488, (371027 : ℚ) / 1152921504606846976⟩], ![⟨(-273283173 : ℚ) / 576460752303423488, (546566347 : ℚ) / 1152921504606846976⟩, ⟨(-101571709 : ℚ) / 288230376151711744, (203143417 : ℚ) / 576460752303423488⟩, ⟨(-70807451 : ℚ) / 1152921504606846976, (35403725 : ℚ) / 576460752303423488⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state27, box27⟩

end ABCFlow.Leg2Tangent.Q2
