/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-125797 : ℚ) / 144115188075855872, (503187 : ℚ) / 576460752303423488⟩, ⟨(-203067 : ℚ) / 288230376151711744, (406137 : ℚ) / 576460752303423488⟩, ⟨(-38919 : ℚ) / 288230376151711744, (155677 : ℚ) / 1152921504606846976⟩], ![⟨(-263325291 : ℚ) / 1152921504606846976, (263325291 : ℚ) / 1152921504606846976⟩, ⟨(-212605331 : ℚ) / 1152921504606846976, (212605317 : ℚ) / 1152921504606846976⟩, ⟨(-37693785 : ℚ) / 1152921504606846976, (37693783 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state23, box23⟩

end ABCFlow.Leg3Tangent.Q3
