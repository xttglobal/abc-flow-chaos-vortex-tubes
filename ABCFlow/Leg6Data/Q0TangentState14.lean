/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-76547 : ℚ) / 288230376151711744, (306187 : ℚ) / 1152921504606846976⟩, ⟨(-117521 : ℚ) / 288230376151711744, (235041 : ℚ) / 576460752303423488⟩, ⟨(-136689 : ℚ) / 1152921504606846976, (8543 : ℚ) / 72057594037927936⟩], ![⟨(-3082629 : ℚ) / 1152921504606846976, (3082629 : ℚ) / 1152921504606846976⟩, ⟨(-4693407 : ℚ) / 1152921504606846976, (586675 : ℚ) / 144115188075855872⟩, ⟨(-1442851 : ℚ) / 1152921504606846976, (1442851 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state14, box14⟩

end ABCFlow.Leg6Tangent.Q0
