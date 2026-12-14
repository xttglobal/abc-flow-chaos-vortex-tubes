/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-51175251511 : ℚ) / 72057594037927936, (51175251533 : ℚ) / 72057594037927936⟩, ⟨(-47623757313 : ℚ) / 576460752303423488, (95247514625 : ℚ) / 1152921504606846976⟩, ⟨(-17762522551 : ℚ) / 288230376151711744, (71050090207 : ℚ) / 1152921504606846976⟩], ![⟨(-6125090132071 : ℚ) / 1152921504606846976, (3062545067209 : ℚ) / 576460752303423488⟩, ⟨(-166112993677 : ℚ) / 288230376151711744, (664451974693 : ℚ) / 1152921504606846976⟩, ⟨(-487003071189 : ℚ) / 1152921504606846976, (121750767799 : ℚ) / 288230376151711744⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state96, box96⟩

end ABCFlow.Leg8Tangent.Q1
