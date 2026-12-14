/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-85877333 : ℚ) / 1152921504606846976, (85877507 : ℚ) / 1152921504606846976⟩, ⟨(-4819651 : ℚ) / 288230376151711744, (19278615 : ℚ) / 1152921504606846976⟩, ⟨(-6506191 : ℚ) / 576460752303423488, (6506191 : ℚ) / 576460752303423488⟩], ![⟨(-10924113523 : ℚ) / 1152921504606846976, (10924113513 : ℚ) / 1152921504606846976⟩, ⟨(-1277344531 : ℚ) / 1152921504606846976, (638672263 : ℚ) / 576460752303423488⟩, ⟨(-252261181 : ℚ) / 576460752303423488, (504522361 : ℚ) / 1152921504606846976⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state43, box43⟩

end ABCFlow.Leg2Tangent.Q2
