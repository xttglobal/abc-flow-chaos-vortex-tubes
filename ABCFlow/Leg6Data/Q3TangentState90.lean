/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-6726087341 : ℚ) / 1152921504606846976, (6726087221 : ℚ) / 1152921504606846976⟩, ⟨(-1962821571 : ℚ) / 288230376151711744, (981410785 : ℚ) / 144115188075855872⟩, ⟨(-619968179 : ℚ) / 1152921504606846976, (154992045 : ℚ) / 288230376151711744⟩], ![⟨(-15543258065 : ℚ) / 144115188075855872, (31086516137 : ℚ) / 288230376151711744⟩, ⟨(-31381485773 : ℚ) / 288230376151711744, (125525943081 : ℚ) / 1152921504606846976⟩, ⟨(-9956963497 : ℚ) / 1152921504606846976, (9956963499 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state90, box90⟩

end ABCFlow.Leg6Tangent.Q3
