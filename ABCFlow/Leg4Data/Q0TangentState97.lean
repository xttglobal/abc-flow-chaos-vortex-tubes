/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-367944517949 : ℚ) / 576460752303423488, (183972258103 : ℚ) / 288230376151711744⟩, ⟨(-81882930917 : ℚ) / 1152921504606846976, (81882930905 : ℚ) / 1152921504606846976⟩, ⟨(-15581327657 : ℚ) / 288230376151711744, (31162655319 : ℚ) / 576460752303423488⟩], ![⟨(-6250560313873 : ℚ) / 1152921504606846976, (3125280156045 : ℚ) / 576460752303423488⟩, ⟨(-649341511063 : ℚ) / 1152921504606846976, (649341511095 : ℚ) / 1152921504606846976⟩, ⟨(-243583648355 : ℚ) / 576460752303423488, (121791824171 : ℚ) / 288230376151711744⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state97, box97⟩

end ABCFlow.Leg4Tangent.Q0
