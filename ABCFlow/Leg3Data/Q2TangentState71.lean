/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-7266384175 : ℚ) / 576460752303423488, (14532767313 : ℚ) / 1152921504606846976⟩, ⟨(-11528599757 : ℚ) / 576460752303423488, (11528599749 : ℚ) / 576460752303423488⟩, ⟨(-18226574401 : ℚ) / 1152921504606846976, (4556643601 : ℚ) / 288230376151711744⟩], ![⟨(-23678837083 : ℚ) / 144115188075855872, (47357674197 : ℚ) / 288230376151711744⟩, ⟨(-104350046449 : ℚ) / 576460752303423488, (26087511611 : ℚ) / 144115188075855872⟩, ⟨(-40965249133 : ℚ) / 288230376151711744, (40965249133 : ℚ) / 288230376151711744⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state71, box71⟩

end ABCFlow.Leg3Tangent.Q2
