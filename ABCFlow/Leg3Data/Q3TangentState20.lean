/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-600699 : ℚ) / 1152921504606846976, (75087 : ℚ) / 144115188075855872⟩, ⟨(-487109 : ℚ) / 1152921504606846976, (487113 : ℚ) / 1152921504606846976⟩, ⟨(-106409 : ℚ) / 1152921504606846976, (53205 : ℚ) / 576460752303423488⟩], ![⟨(-160220737 : ℚ) / 1152921504606846976, (160220739 : ℚ) / 1152921504606846976⟩, ⟨(-130013715 : ℚ) / 1152921504606846976, (130013705 : ℚ) / 1152921504606846976⟩, ⟨(-27245365 : ℚ) / 1152921504606846976, (6811341 : ℚ) / 288230376151711744⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state20, box20⟩

end ABCFlow.Leg3Tangent.Q3
