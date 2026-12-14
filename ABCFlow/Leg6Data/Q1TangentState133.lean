/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State133
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box133 : Fin 2 → JetChecker.Box := ![![⟨(-103970721083 : ℚ) / 288230376151711744, (207941443289 : ℚ) / 576460752303423488⟩, ⟨(-34308836627 : ℚ) / 288230376151711744, (137235346725 : ℚ) / 1152921504606846976⟩, ⟨(-85156789121 : ℚ) / 1152921504606846976, (21289197281 : ℚ) / 288230376151711744⟩], ![⟨(-5928101249939 : ℚ) / 1152921504606846976, (5928101247695 : ℚ) / 1152921504606846976⟩, ⟨(-1097707072211 : ℚ) / 1152921504606846976, (548853536035 : ℚ) / 576460752303423488⟩, ⟨(-535361616285 : ℚ) / 1152921504606846976, (535361616281 : ℚ) / 1152921504606846976⟩]]

def state133 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state133, box133⟩

end ABCFlow.Leg6Tangent.Q1
