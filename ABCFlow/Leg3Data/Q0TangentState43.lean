/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-1243193 : ℚ) / 18014398509481984, (4972769 : ℚ) / 72057594037927936⟩, ⟨(-17768449 : ℚ) / 1152921504606846976, (8884219 : ℚ) / 576460752303423488⟩, ⟨(-1497709 : ℚ) / 144115188075855872, (5990837 : ℚ) / 576460752303423488⟩], ![⟨(-10890078687 : ℚ) / 1152921504606846976, (10890078859 : ℚ) / 1152921504606846976⟩, ⟨(-1265693173 : ℚ) / 1152921504606846976, (1265693189 : ℚ) / 1152921504606846976⟩, ⟨(-497910153 : ℚ) / 1152921504606846976, (248955077 : ℚ) / 576460752303423488⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state43, box43⟩

end ABCFlow.Leg3Tangent.Q0
