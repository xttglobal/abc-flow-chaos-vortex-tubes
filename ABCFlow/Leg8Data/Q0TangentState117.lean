/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-1409809391957 : ℚ) / 1152921504606846976, (704904695841 : ℚ) / 576460752303423488⟩, ⟨(-995853295357 : ℚ) / 1152921504606846976, (62240830959 : ℚ) / 72057594037927936⟩, ⟨(-422183709223 : ℚ) / 1152921504606846976, (422183709209 : ℚ) / 1152921504606846976⟩], ![⟨(-4324903388873 : ℚ) / 576460752303423488, (4324903389649 : ℚ) / 576460752303423488⟩, ⟨(-5922606459481 : ℚ) / 1152921504606846976, (740325807437 : ℚ) / 144115188075855872⟩, ⟨(-1233494817715 : ℚ) / 576460752303423488, (2466989635437 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state117, box117⟩

end ABCFlow.Leg8Tangent.Q0
