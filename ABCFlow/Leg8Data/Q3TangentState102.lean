/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-341762996161 : ℚ) / 576460752303423488, (683525992989 : ℚ) / 1152921504606846976⟩, ⟨(-209165333091 : ℚ) / 1152921504606846976, (209165333103 : ℚ) / 1152921504606846976⟩, ⟨(-43884441797 : ℚ) / 576460752303423488, (87768883587 : ℚ) / 1152921504606846976⟩], ![⟨(-5031316064421 : ℚ) / 1152921504606846976, (5031316065515 : ℚ) / 1152921504606846976⟩, ⟨(-669970438197 : ℚ) / 576460752303423488, (1339940876389 : ℚ) / 1152921504606846976⟩, ⟨(-265499171699 : ℚ) / 576460752303423488, (265499171701 : ℚ) / 576460752303423488⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state102, box102⟩

end ABCFlow.Leg8Tangent.Q3
