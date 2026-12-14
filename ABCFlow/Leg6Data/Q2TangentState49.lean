/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-193183163 : ℚ) / 576460752303423488, (96591579 : ℚ) / 288230376151711744⟩, ⟨(-26543073 : ℚ) / 576460752303423488, (53086141 : ℚ) / 1152921504606846976⟩, ⟨(-72469633 : ℚ) / 576460752303423488, (36234813 : ℚ) / 288230376151711744⟩], ![⟨(-5831205157 : ℚ) / 576460752303423488, (5831205157 : ℚ) / 576460752303423488⟩, ⟨(-1610226221 : ℚ) / 1152921504606846976, (805113109 : ℚ) / 576460752303423488⟩, ⟨(-2248692173 : ℚ) / 576460752303423488, (4497384339 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state49, box49⟩

end ABCFlow.Leg6Tangent.Q2
