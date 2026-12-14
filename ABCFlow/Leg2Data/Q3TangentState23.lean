/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1082427 : ℚ) / 1152921504606846976, (1082423 : ℚ) / 1152921504606846976⟩, ⟨(-873595 : ℚ) / 1152921504606846976, (436799 : ℚ) / 576460752303423488⟩, ⟨(-167397 : ℚ) / 1152921504606846976, (41849 : ℚ) / 288230376151711744⟩], ![⟨(-131842885 : ℚ) / 576460752303423488, (65921441 : ℚ) / 288230376151711744⟩, ⟨(-212886227 : ℚ) / 1152921504606846976, (53221555 : ℚ) / 288230376151711744⟩, ⟨(-18867077 : ℚ) / 576460752303423488, (37734155 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state23, box23⟩

end ABCFlow.Leg2Tangent.Q3
