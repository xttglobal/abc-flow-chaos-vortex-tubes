/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-620562603789 : ℚ) / 1152921504606846976, (620562601779 : ℚ) / 1152921504606846976⟩, ⟨(-240351411957 : ℚ) / 1152921504606846976, (938872703 : ℚ) / 4503599627370496⟩, ⟨(-102227955565 : ℚ) / 1152921504606846976, (102227955563 : ℚ) / 1152921504606846976⟩], ![⟨(-1136124569985 : ℚ) / 288230376151711744, (2272249139605 : ℚ) / 576460752303423488⟩, ⟨(-1523865436105 : ℚ) / 1152921504606846976, (761932718059 : ℚ) / 576460752303423488⟩, ⟨(-611413809275 : ℚ) / 1152921504606846976, (611413809271 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state103, box103⟩

end ABCFlow.Leg8Tangent.Q2
