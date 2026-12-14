/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-193280163 : ℚ) / 576460752303423488, (386560309 : ℚ) / 1152921504606846976⟩, ⟨(-26596989 : ℚ) / 576460752303423488, (26596989 : ℚ) / 576460752303423488⟩, ⟨(-72515363 : ℚ) / 576460752303423488, (145030715 : ℚ) / 1152921504606846976⟩], ![⟨(-11673830711 : ℚ) / 1152921504606846976, (5836915347 : ℚ) / 576460752303423488⟩, ⟨(-1614277515 : ℚ) / 1152921504606846976, (403569377 : ℚ) / 288230376151711744⟩, ⟨(-2251225025 : ℚ) / 576460752303423488, (1125612509 : ℚ) / 288230376151711744⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state49, box49⟩

end ABCFlow.Leg6Tangent.Q0
