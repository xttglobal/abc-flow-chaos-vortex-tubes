/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-69115853 : ℚ) / 1152921504606846976, (69115805 : ℚ) / 1152921504606846976⟩, ⟨(-16408201 : ℚ) / 1152921504606846976, (16408185 : ℚ) / 1152921504606846976⟩, ⟨(-2591539 : ℚ) / 288230376151711744, (10366157 : ℚ) / 1152921504606846976⟩], ![⟨(-9200919423 : ℚ) / 1152921504606846976, (9200919457 : ℚ) / 1152921504606846976⟩, ⟨(-1233392253 : ℚ) / 1152921504606846976, (616696127 : ℚ) / 576460752303423488⟩, ⟨(-454531783 : ℚ) / 1152921504606846976, (454531783 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state42, box42⟩

end ABCFlow.Leg2Tangent.Q0
