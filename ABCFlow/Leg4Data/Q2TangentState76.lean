/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-18561207647 : ℚ) / 576460752303423488, (9280603835 : ℚ) / 288230376151711744⟩, ⟨(-18778298795 : ℚ) / 576460752303423488, (37556597589 : ℚ) / 1152921504606846976⟩, ⟨(-35379735545 : ℚ) / 1152921504606846976, (8844933887 : ℚ) / 288230376151711744⟩], ![⟨(-353392514513 : ℚ) / 1152921504606846976, (176696257313 : ℚ) / 576460752303423488⟩, ⟨(-77250562007 : ℚ) / 288230376151711744, (77250562009 : ℚ) / 288230376151711744⟩, ⟨(-289372736933 : ℚ) / 1152921504606846976, (9042898029 : ℚ) / 36028797018963968⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state76, box76⟩

end ABCFlow.Leg4Tangent.Q2
