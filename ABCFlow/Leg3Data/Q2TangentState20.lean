/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-300351 : ℚ) / 576460752303423488, (600699 : ℚ) / 1152921504606846976⟩, ⟨(-243577 : ℚ) / 576460752303423488, (243573 : ℚ) / 576460752303423488⟩, ⟨(-53203 : ℚ) / 576460752303423488, (53203 : ℚ) / 576460752303423488⟩], ![⟨(-160222571 : ℚ) / 1152921504606846976, (80111289 : ℚ) / 576460752303423488⟩, ⟨(-8126657 : ℚ) / 72057594037927936, (65013255 : ℚ) / 576460752303423488⟩, ⟨(-27243263 : ℚ) / 1152921504606846976, (106419 : ℚ) / 4503599627370496⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state20, box20⟩

end ABCFlow.Leg3Tangent.Q2
