/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-17133 : ℚ) / 576460752303423488, (34267 : ℚ) / 1152921504606846976⟩, ⟨(-26667 : ℚ) / 1152921504606846976, (13333 : ℚ) / 576460752303423488⟩, ⟨(-14045 : ℚ) / 576460752303423488, (3511 : ℚ) / 144115188075855872⟩], ![⟨(-2388693 : ℚ) / 288230376151711744, (4777387 : ℚ) / 576460752303423488⟩, ⟨(-7475681 : ℚ) / 1152921504606846976, (7475681 : ℚ) / 1152921504606846976⟩, ⟨(-7881345 : ℚ) / 1152921504606846976, (7881347 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state5, box5⟩

end ABCFlow.Leg4Tangent.Q0
