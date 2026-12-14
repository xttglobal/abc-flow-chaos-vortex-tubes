/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-29415326177 : ℚ) / 144115188075855872, (117661305873 : ℚ) / 576460752303423488⟩, ⟨(-6952073121 : ℚ) / 288230376151711744, (13904146411 : ℚ) / 576460752303423488⟩, ⟨(-823561401 : ℚ) / 1152921504606846976, (823561401 : ℚ) / 1152921504606846976⟩], ![⟨(-3825489674797 : ℚ) / 1152921504606846976, (956372419047 : ℚ) / 288230376151711744⟩, ⟨(-437698692021 : ℚ) / 1152921504606846976, (109424673051 : ℚ) / 288230376151711744⟩, ⟨(-7300346333 : ℚ) / 1152921504606846976, (3650173167 : ℚ) / 576460752303423488⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state112, box112⟩

end ABCFlow.Leg6Tangent.Q2
