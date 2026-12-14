/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-42784213945 : ℚ) / 1152921504606846976, (5348026743 : ℚ) / 144115188075855872⟩, ⟨(-33052696103 : ℚ) / 1152921504606846976, (33052696105 : ℚ) / 1152921504606846976⟩, ⟨(-37314435573 : ℚ) / 1152921504606846976, (37314435577 : ℚ) / 1152921504606846976⟩], ![⟨(-99944393527 : ℚ) / 288230376151711744, (199888786811 : ℚ) / 576460752303423488⟩, ⟨(-279471587957 : ℚ) / 1152921504606846976, (279471587957 : ℚ) / 1152921504606846976⟩, ⟨(-313865828087 : ℚ) / 1152921504606846976, (313865828079 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state76, box76⟩

end ABCFlow.Leg2Tangent.Q3
