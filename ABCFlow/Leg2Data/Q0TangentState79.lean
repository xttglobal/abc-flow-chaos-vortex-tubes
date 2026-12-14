/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-35079618847 : ℚ) / 576460752303423488, (70159237479 : ℚ) / 1152921504606846976⟩, ⟨(-16896141049 : ℚ) / 576460752303423488, (33792282091 : ℚ) / 1152921504606846976⟩, ⟨(-26167691761 : ℚ) / 576460752303423488, (52335383529 : ℚ) / 1152921504606846976⟩], ![⟨(-157205719969 : ℚ) / 288230376151711744, (314411440009 : ℚ) / 576460752303423488⟩, ⟨(-141956323627 : ℚ) / 576460752303423488, (141956323621 : ℚ) / 576460752303423488⟩, ⟨(-438342936317 : ℚ) / 1152921504606846976, (219171468165 : ℚ) / 576460752303423488⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state79, box79⟩

end ABCFlow.Leg2Tangent.Q0
