/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-7658495595 : ℚ) / 576460752303423488, (3829247809 : ℚ) / 288230376151711744⟩, ⟨(-8436529761 : ℚ) / 576460752303423488, (8436529835 : ℚ) / 576460752303423488⟩, ⟨(-143205629 : ℚ) / 576460752303423488, (286411257 : ℚ) / 1152921504606846976⟩], ![⟨(-265700773931 : ℚ) / 1152921504606846976, (132850386879 : ℚ) / 576460752303423488⟩, ⟨(-269690319069 : ℚ) / 1152921504606846976, (134845159485 : ℚ) / 576460752303423488⟩, ⟨(-4529190297 : ℚ) / 1152921504606846976, (4529190297 : ℚ) / 1152921504606846976⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state97, box97⟩

end ABCFlow.Leg6Tangent.Q1
