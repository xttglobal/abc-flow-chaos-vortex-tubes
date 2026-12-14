/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-20694465573 : ℚ) / 288230376151711744, (41388931435 : ℚ) / 576460752303423488⟩, ⟨(-36778248253 : ℚ) / 1152921504606846976, (36778248571 : ℚ) / 1152921504606846976⟩, ⟨(-35483129 : ℚ) / 144115188075855872, (283865031 : ℚ) / 1152921504606846976⟩], ![⟨(-676756901971 : ℚ) / 576460752303423488, (1353513803335 : ℚ) / 1152921504606846976⟩, ⟨(-586410562081 : ℚ) / 1152921504606846976, (586410561871 : ℚ) / 1152921504606846976⟩, ⟨(-463234659 : ℚ) / 144115188075855872, (3705877271 : ℚ) / 1152921504606846976⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state106, box106⟩

end ABCFlow.Leg6Tangent.Q1
