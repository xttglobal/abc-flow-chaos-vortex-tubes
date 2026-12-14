/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-99022312069 : ℚ) / 1152921504606846976, (99022311815 : ℚ) / 1152921504606846976⟩, ⟨(-10774081529 : ℚ) / 288230376151711744, (43096326109 : ℚ) / 1152921504606846976⟩, ⟨(-58414286777 : ℚ) / 1152921504606846976, (58414286787 : ℚ) / 1152921504606846976⟩], ![⟨(-878284793199 : ℚ) / 1152921504606846976, (109785599171 : ℚ) / 144115188075855872⟩, ⟨(-180774732567 : ℚ) / 576460752303423488, (361549465119 : ℚ) / 1152921504606846976⟩, ⟨(-244554750249 : ℚ) / 576460752303423488, (489109500513 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state81, box81⟩

end ABCFlow.Leg2Tangent.Q0
