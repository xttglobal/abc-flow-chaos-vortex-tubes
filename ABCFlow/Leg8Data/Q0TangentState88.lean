/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-91634217271 : ℚ) / 288230376151711744, (22908554279 : ℚ) / 72057594037927936⟩, ⟨(-88507778739 : ℚ) / 1152921504606846976, (11063472343 : ℚ) / 144115188075855872⟩, ⟨(-55649159333 : ℚ) / 1152921504606846976, (55649159329 : ℚ) / 1152921504606846976⟩], ![⟨(-1379609679655 : ℚ) / 576460752303423488, (689804840671 : ℚ) / 288230376151711744⟩, ⟨(-9970438747 : ℚ) / 18014398509481984, (9970438747 : ℚ) / 18014398509481984⟩, ⟨(-400700552005 : ℚ) / 1152921504606846976, (200350276003 : ℚ) / 576460752303423488⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state88, box88⟩

end ABCFlow.Leg8Tangent.Q0
