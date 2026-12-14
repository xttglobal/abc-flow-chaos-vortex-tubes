/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-3544395 : ℚ) / 1152921504606846976, (3544391 : ℚ) / 1152921504606846976⟩, ⟨(-314217 : ℚ) / 144115188075855872, (628435 : ℚ) / 288230376151711744⟩, ⟨(-583779 : ℚ) / 1152921504606846976, (583779 : ℚ) / 1152921504606846976⟩], ![⟨(-196302873 : ℚ) / 288230376151711744, (785211477 : ℚ) / 1152921504606846976⟩, ⟨(-268001833 : ℚ) / 576460752303423488, (536003655 : ℚ) / 1152921504606846976⟩, ⟨(-97359223 : ℚ) / 1152921504606846976, (97359223 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state29, box29⟩

end ABCFlow.Leg2Tangent.Q3
