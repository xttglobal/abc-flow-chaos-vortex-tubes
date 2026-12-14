/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-220525027 : ℚ) / 1152921504606846976, (220524487 : ℚ) / 1152921504606846976⟩, ⟨(-5510259 : ℚ) / 144115188075855872, (44082049 : ℚ) / 1152921504606846976⟩, ⟨(-37242755 : ℚ) / 1152921504606846976, (18621377 : ℚ) / 576460752303423488⟩], ![⟨(-6321271367 : ℚ) / 288230376151711744, (12642542911 : ℚ) / 576460752303423488⟩, ⟨(-402482049 : ℚ) / 288230376151711744, (201241025 : ℚ) / 144115188075855872⟩, ⟨(-435292631 : ℚ) / 576460752303423488, (870585263 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state48, box48⟩

end ABCFlow.Leg4Tangent.Q3
