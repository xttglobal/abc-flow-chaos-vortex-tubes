/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-29623 : ℚ) / 144115188075855872, (118495 : ℚ) / 576460752303423488⟩, ⟨(-84269 : ℚ) / 576460752303423488, (21067 : ℚ) / 144115188075855872⟩, ⟨(-49735 : ℚ) / 576460752303423488, (24867 : ℚ) / 288230376151711744⟩], ![⟨(-59819429 : ℚ) / 1152921504606846976, (29909715 : ℚ) / 576460752303423488⟩, ⟨(-21337367 : ℚ) / 576460752303423488, (42674735 : ℚ) / 1152921504606846976⟩, ⟨(-12627273 : ℚ) / 576460752303423488, (12627273 : ℚ) / 576460752303423488⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state13, box13⟩

end ABCFlow.Leg2Tangent.Q0
