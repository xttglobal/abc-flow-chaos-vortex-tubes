/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-71585718949 : ℚ) / 1152921504606846976, (8948214839 : ℚ) / 144115188075855872⟩, ⟨(-37552829611 : ℚ) / 1152921504606846976, (9388207399 : ℚ) / 288230376151711744⟩, ⟨(-268571459 : ℚ) / 1152921504606846976, (4196429 : ℚ) / 18014398509481984⟩], ![⟨(-1172683998331 : ℚ) / 1152921504606846976, (1172683998291 : ℚ) / 1152921504606846976⟩, ⟨(-599129488485 : ℚ) / 1152921504606846976, (599129488433 : ℚ) / 1152921504606846976⟩, ⟨(-1817549705 : ℚ) / 576460752303423488, (3635099407 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state105, box105⟩

end ABCFlow.Leg6Tangent.Q3
