/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-4198715339 : ℚ) / 1152921504606846976, (4198713611 : ℚ) / 1152921504606846976⟩, ⟨(-1028000417 : ℚ) / 576460752303423488, (2056000825 : ℚ) / 1152921504606846976⟩, ⟨(-961684399 : ℚ) / 576460752303423488, (1923368803 : ℚ) / 1152921504606846976⟩], ![⟨(-336555365 : ℚ) / 2251799813685248, (43079086521 : ℚ) / 288230376151711744⟩, ⟨(-673798891 : ℚ) / 36028797018963968, (10780782255 : ℚ) / 576460752303423488⟩, ⟨(-19764295159 : ℚ) / 1152921504606846976, (1235268447 : ℚ) / 72057594037927936⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state60, box60⟩

end ABCFlow.Leg4Tangent.Q0
