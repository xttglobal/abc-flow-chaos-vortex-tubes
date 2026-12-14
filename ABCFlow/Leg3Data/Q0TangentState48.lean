/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-236828399 : ℚ) / 1152921504606846976, (236828291 : ℚ) / 1152921504606846976⟩, ⟨(-49078863 : ℚ) / 1152921504606846976, (24539427 : ℚ) / 576460752303423488⟩, ⟨(-10258717 : ℚ) / 288230376151711744, (20517435 : ℚ) / 576460752303423488⟩], ![⟨(-25376787167 : ℚ) / 1152921504606846976, (3172098443 : ℚ) / 144115188075855872⟩, ⟨(-1679289459 : ℚ) / 1152921504606846976, (839644737 : ℚ) / 576460752303423488⟩, ⟨(-916113469 : ℚ) / 1152921504606846976, (916113471 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state48, box48⟩

end ABCFlow.Leg3Tangent.Q0
