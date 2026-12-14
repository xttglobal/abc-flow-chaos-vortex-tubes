/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-92327117 : ℚ) / 1152921504606846976, (46163695 : ℚ) / 576460752303423488⟩, ⟨(-9698223 : ℚ) / 576460752303423488, (19396469 : ℚ) / 1152921504606846976⟩, ⟨(-6952869 : ℚ) / 576460752303423488, (13905739 : ℚ) / 1152921504606846976⟩], ![⟨(-3213687881 : ℚ) / 288230376151711744, (6427375587 : ℚ) / 576460752303423488⟩, ⟨(-1288331883 : ℚ) / 1152921504606846976, (1288331861 : ℚ) / 1152921504606846976⟩, ⟨(-67260905 : ℚ) / 144115188075855872, (67260905 : ℚ) / 144115188075855872⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state44, box44⟩

end ABCFlow.Leg4Tangent.Q1
