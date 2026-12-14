/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-30331429739 : ℚ) / 576460752303423488, (30331429739 : ℚ) / 576460752303423488⟩, ⟨(-33270366171 : ℚ) / 1152921504606846976, (8317591543 : ℚ) / 288230376151711744⟩, ⟨(-48158447283 : ℚ) / 1152921504606846976, (24079223643 : ℚ) / 576460752303423488⟩], ![⟨(-68758516739 : ℚ) / 144115188075855872, (137517033357 : ℚ) / 288230376151711744⟩, ⟨(-280813540655 : ℚ) / 1152921504606846976, (280813540657 : ℚ) / 1152921504606846976⟩, ⟨(-202462362435 : ℚ) / 576460752303423488, (404924724861 : ℚ) / 1152921504606846976⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state78, box78⟩

end ABCFlow.Leg2Tangent.Q3
