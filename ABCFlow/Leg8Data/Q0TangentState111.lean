/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-200609860341 : ℚ) / 576460752303423488, (401219720319 : ℚ) / 1152921504606846976⟩, ⟨(-230181731573 : ℚ) / 576460752303423488, (460363463149 : ℚ) / 1152921504606846976⟩, ⟨(-102672231093 : ℚ) / 288230376151711744, (205344462179 : ℚ) / 576460752303423488⟩], ![⟨(-1362420133831 : ℚ) / 576460752303423488, (340605033703 : ℚ) / 144115188075855872⟩, ⟨(-2799787463039 : ℚ) / 1152921504606846976, (2799787463043 : ℚ) / 1152921504606846976⟩, ⟨(-2403277476745 : ℚ) / 1152921504606846976, (150204842297 : ℚ) / 72057594037927936⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state111, box111⟩

end ABCFlow.Leg8Tangent.Q0
