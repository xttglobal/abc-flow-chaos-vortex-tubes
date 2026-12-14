/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-148893519263 : ℚ) / 576460752303423488, (148893518881 : ℚ) / 576460752303423488⟩, ⟨(-267245081573 : ℚ) / 1152921504606846976, (33405635195 : ℚ) / 144115188075855872⟩, ⟨(-230273531047 : ℚ) / 1152921504606846976, (57568382765 : ℚ) / 288230376151711744⟩], ![⟨(-1214655735447 : ℚ) / 576460752303423488, (2429311470361 : ℚ) / 1152921504606846976⟩, ⟨(-59844261189 : ℚ) / 36028797018963968, (1915016358033 : ℚ) / 1152921504606846976⟩, ⟨(-1568072714919 : ℚ) / 1152921504606846976, (784036357461 : ℚ) / 576460752303423488⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state109, box109⟩

end ABCFlow.Leg2Tangent.Q1
