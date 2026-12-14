/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-4541517 : ℚ) / 288230376151711744, (18166053 : ℚ) / 1152921504606846976⟩, ⟨(-879979 : ℚ) / 144115188075855872, (7039813 : ℚ) / 1152921504606846976⟩, ⟨(-1399199 : ℚ) / 576460752303423488, (1399199 : ℚ) / 576460752303423488⟩], ![⟨(-1572414529 : ℚ) / 576460752303423488, (1572414537 : ℚ) / 576460752303423488⟩, ⟨(-490625481 : ℚ) / 576460752303423488, (981250963 : ℚ) / 1152921504606846976⟩, ⟨(-61616561 : ℚ) / 288230376151711744, (61616561 : ℚ) / 288230376151711744⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state36, box36⟩

end ABCFlow.Leg2Tangent.Q0
