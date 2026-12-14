/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-186437808299 : ℚ) / 288230376151711744, (372875616791 : ℚ) / 576460752303423488⟩, ⟨(-279724405541 : ℚ) / 576460752303423488, (279724405529 : ℚ) / 576460752303423488⟩, ⟨(-71782415957 : ℚ) / 288230376151711744, (143564831901 : ℚ) / 576460752303423488⟩], ![⟨(-720288485843 : ℚ) / 144115188075855872, (5762307885853 : ℚ) / 1152921504606846976⟩, ⟨(-2073632718819 : ℚ) / 576460752303423488, (1036816359401 : ℚ) / 288230376151711744⟩, ⟨(-2088639837345 : ℚ) / 1152921504606846976, (2088639837299 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state116, box116⟩

end ABCFlow.Leg3Tangent.Q3
