/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-352642132485 : ℚ) / 576460752303423488, (705284268711 : ℚ) / 1152921504606846976⟩, ⟨(-337353194057 : ℚ) / 1152921504606846976, (42169149257 : ℚ) / 144115188075855872⟩, ⟨(-148018461359 : ℚ) / 1152921504606846976, (9251153835 : ℚ) / 72057594037927936⟩], ![⟨(-677214677471 : ℚ) / 144115188075855872, (5417717423739 : ℚ) / 1152921504606846976⟩, ⟨(-2244244252865 : ℚ) / 1152921504606846976, (1122122126417 : ℚ) / 576460752303423488⟩, ⟨(-464221353377 : ℚ) / 576460752303423488, (58027669173 : ℚ) / 72057594037927936⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state105, box105⟩

end ABCFlow.Leg7Tangent.Q2
