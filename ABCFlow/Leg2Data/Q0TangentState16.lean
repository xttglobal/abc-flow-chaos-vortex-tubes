/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-378773 : ℚ) / 1152921504606846976, (378781 : ℚ) / 1152921504606846976⟩, ⟨(-272919 : ℚ) / 1152921504606846976, (136457 : ℚ) / 576460752303423488⟩, ⟨(-98349 : ℚ) / 1152921504606846976, (24587 : ℚ) / 288230376151711744⟩], ![⟨(-47755461 : ℚ) / 576460752303423488, (95510925 : ℚ) / 1152921504606846976⟩, ⟨(-8613935 : ℚ) / 144115188075855872, (34455741 : ℚ) / 576460752303423488⟩, ⟨(-24751343 : ℚ) / 1152921504606846976, (24751343 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state16, box16⟩

end ABCFlow.Leg2Tangent.Q0
