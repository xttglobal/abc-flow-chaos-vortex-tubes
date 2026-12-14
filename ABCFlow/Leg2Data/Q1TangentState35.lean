/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-3588459 : ℚ) / 288230376151711744, (897113 : ℚ) / 72057594037927936⟩, ⟨(-6152495 : ℚ) / 1152921504606846976, (6152481 : ℚ) / 1152921504606846976⟩, ⟨(-1124787 : ℚ) / 576460752303423488, (1124787 : ℚ) / 576460752303423488⟩], ![⟨(-1295017721 : ℚ) / 576460752303423488, (2590035421 : ℚ) / 1152921504606846976⟩, ⟨(-928845165 : ℚ) / 1152921504606846976, (928845161 : ℚ) / 1152921504606846976⟩, ⟨(-220061217 : ℚ) / 1152921504606846976, (220061217 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state35, box35⟩

end ABCFlow.Leg2Tangent.Q1
