/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-45101769 : ℚ) / 1152921504606846976, (11275437 : ℚ) / 288230376151711744⟩, ⟨(-36127761 : ℚ) / 1152921504606846976, (9031937 : ℚ) / 288230376151711744⟩, ⟨(-13452453 : ℚ) / 576460752303423488, (26904907 : ℚ) / 1152921504606846976⟩], ![⟨(-277300389 : ℚ) / 288230376151711744, (1109201591 : ℚ) / 1152921504606846976⟩, ⟨(-492327321 : ℚ) / 576460752303423488, (984654681 : ℚ) / 1152921504606846976⟩, ⟨(-97422063 : ℚ) / 144115188075855872, (97422063 : ℚ) / 144115188075855872⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state33, box33⟩

end ABCFlow.Leg6Tangent.Q1
