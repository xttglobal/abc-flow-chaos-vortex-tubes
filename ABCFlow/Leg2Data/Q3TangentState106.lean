/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-179929749507 : ℚ) / 576460752303423488, (359859499027 : ℚ) / 1152921504606846976⟩, ⟨(-117547990065 : ℚ) / 576460752303423488, (235095980127 : ℚ) / 1152921504606846976⟩, ⟨(-130066680491 : ℚ) / 1152921504606846976, (130066680497 : ℚ) / 1152921504606846976⟩], ![⟨(-1511987175743 : ℚ) / 576460752303423488, (755993587531 : ℚ) / 288230376151711744⟩, ⟨(-853061251333 : ℚ) / 576460752303423488, (853061251341 : ℚ) / 576460752303423488⟩, ⟨(-891870575993 : ℚ) / 1152921504606846976, (445935287991 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state106, box106⟩

end ABCFlow.Leg2Tangent.Q3
