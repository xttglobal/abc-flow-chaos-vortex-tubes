/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-304200052461 : ℚ) / 288230376151711744, (1216800209585 : ℚ) / 1152921504606846976⟩, ⟨(-768508599951 : ℚ) / 1152921504606846976, (192127149993 : ℚ) / 288230376151711744⟩, ⟨(-295530422455 : ℚ) / 1152921504606846976, (295530422483 : ℚ) / 1152921504606846976⟩], ![⟨(-4603399534471 : ℚ) / 576460752303423488, (9206799069821 : ℚ) / 1152921504606846976⟩, ⟨(-5656884936125 : ℚ) / 1152921504606846976, (5656884936109 : ℚ) / 1152921504606846976⟩, ⟨(-2138058705219 : ℚ) / 1152921504606846976, (2138058705205 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state118, box118⟩

end ABCFlow.Leg3Tangent.Q0
