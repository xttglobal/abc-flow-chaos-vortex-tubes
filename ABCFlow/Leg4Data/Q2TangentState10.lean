/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-51125 : ℚ) / 576460752303423488, (102249 : ℚ) / 1152921504606846976⟩, ⟨(-10923 : ℚ) / 144115188075855872, (87381 : ℚ) / 1152921504606846976⟩, ⟨(-65173 : ℚ) / 1152921504606846976, (16293 : ℚ) / 288230376151711744⟩], ![⟨(-3661341 : ℚ) / 144115188075855872, (29290731 : ℚ) / 1152921504606846976⟩, ⟨(-25139415 : ℚ) / 1152921504606846976, (3142427 : ℚ) / 144115188075855872⟩, ⟨(-9400631 : ℚ) / 576460752303423488, (18801263 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state10, box10⟩

end ABCFlow.Leg4Tangent.Q2
