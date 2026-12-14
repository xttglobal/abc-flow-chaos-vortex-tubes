/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-30661 : ℚ) / 576460752303423488, (61321 : ℚ) / 1152921504606846976⟩, ⟨(-57609 : ℚ) / 1152921504606846976, (7201 : ℚ) / 144115188075855872⟩, ⟨(-50551 : ℚ) / 1152921504606846976, (50551 : ℚ) / 1152921504606846976⟩], ![⟨(-6636585 : ℚ) / 576460752303423488, (13273171 : ℚ) / 1152921504606846976⟩, ⟨(-12539353 : ℚ) / 1152921504606846976, (12539353 : ℚ) / 1152921504606846976⟩, ⟨(-1377555 : ℚ) / 144115188075855872, (11020441 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state7, box7⟩

end ABCFlow.Leg8Tangent.Q0
