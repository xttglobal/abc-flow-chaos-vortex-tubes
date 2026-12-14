/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-384298265 : ℚ) / 144115188075855872, (1537193041 : ℚ) / 576460752303423488⟩, ⟨(-143711635 : ℚ) / 576460752303423488, (287423267 : ℚ) / 1152921504606846976⟩, ⟨(-296050419 : ℚ) / 1152921504606846976, (296050411 : ℚ) / 1152921504606846976⟩], ![⟨(-89071778445 : ℚ) / 1152921504606846976, (44535889131 : ℚ) / 576460752303423488⟩, ⟨(-648687087 : ℚ) / 144115188075855872, (40542943 : ℚ) / 9007199254740992⟩, ⟨(-1346631763 : ℚ) / 288230376151711744, (336657941 : ℚ) / 72057594037927936⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state66, box66⟩

end ABCFlow.Leg6Tangent.Q1
