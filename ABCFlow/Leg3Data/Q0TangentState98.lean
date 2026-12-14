/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-590676353045 : ℚ) / 1152921504606846976, (590676352023 : ℚ) / 1152921504606846976⟩, ⟨(-9442233457 : ℚ) / 144115188075855872, (37768933821 : ℚ) / 576460752303423488⟩, ⟨(-26490963597 : ℚ) / 576460752303423488, (52981927207 : ℚ) / 1152921504606846976⟩], ![⟨(-85376016041 : ℚ) / 18014398509481984, (5464065030313 : ℚ) / 1152921504606846976⟩, ⟨(-631204406761 : ℚ) / 1152921504606846976, (631204406765 : ℚ) / 1152921504606846976⟩, ⟨(-53606402813 : ℚ) / 144115188075855872, (107212805625 : ℚ) / 288230376151711744⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state98, box98⟩

end ABCFlow.Leg3Tangent.Q0
