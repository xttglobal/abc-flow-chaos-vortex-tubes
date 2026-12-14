/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-1302669 : ℚ) / 1152921504606846976, (651333 : ℚ) / 576460752303423488⟩, ⟨(-260841 : ℚ) / 288230376151711744, (521683 : ℚ) / 576460752303423488⟩, ⟨(-99347 : ℚ) / 576460752303423488, (198693 : ℚ) / 1152921504606846976⟩], ![⟨(-157383699 : ℚ) / 576460752303423488, (314767391 : ℚ) / 1152921504606846976⟩, ⟨(-251793875 : ℚ) / 1152921504606846976, (251793867 : ℚ) / 1152921504606846976⟩, ⟨(-43735763 : ℚ) / 1152921504606846976, (43735763 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state24, box24⟩

end ABCFlow.Leg2Tangent.Q3
