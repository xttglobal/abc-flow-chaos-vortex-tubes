/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-555938325 : ℚ) / 1152921504606846976, (555938367 : ℚ) / 1152921504606846976⟩, ⟨(-135216559 : ℚ) / 1152921504606846976, (33804139 : ℚ) / 288230376151711744⟩, ⟨(-15150477 : ℚ) / 144115188075855872, (15150477 : ℚ) / 144115188075855872⟩], ![⟨(-24879372929 : ℚ) / 576460752303423488, (24879372981 : ℚ) / 576460752303423488⟩, ⟨(-165275637 : ℚ) / 72057594037927936, (2644410191 : ℚ) / 1152921504606846976⟩, ⟨(-921497905 : ℚ) / 576460752303423488, (1842995809 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state52, box52⟩

end ABCFlow.Leg4Tangent.Q2
