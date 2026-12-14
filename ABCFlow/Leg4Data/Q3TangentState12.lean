/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-20907 : ℚ) / 144115188075855872, (167259 : ℚ) / 1152921504606846976⟩, ⟨(-124089 : ℚ) / 1152921504606846976, (62041 : ℚ) / 576460752303423488⟩, ⟨(-41337 : ℚ) / 576460752303423488, (82673 : ℚ) / 1152921504606846976⟩], ![⟨(-48107065 : ℚ) / 1152921504606846976, (12026767 : ℚ) / 288230376151711744⟩, ⟨(-35812801 : ℚ) / 1152921504606846976, (17906401 : ℚ) / 576460752303423488⟩, ⟨(-23929531 : ℚ) / 1152921504606846976, (5982383 : ℚ) / 288230376151711744⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state12, box12⟩

end ABCFlow.Leg4Tangent.Q3
