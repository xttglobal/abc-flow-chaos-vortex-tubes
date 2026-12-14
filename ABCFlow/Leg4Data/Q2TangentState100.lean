/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-197689416063 : ℚ) / 288230376151711744, (790757664525 : ℚ) / 1152921504606846976⟩, ⟨(-100408032985 : ℚ) / 1152921504606846976, (12551004123 : ℚ) / 144115188075855872⟩, ⟨(-35644977629 : ℚ) / 576460752303423488, (17822488815 : ℚ) / 288230376151711744⟩], ![⟨(-6687739408803 : ℚ) / 1152921504606846976, (1671934852357 : ℚ) / 288230376151711744⟩, ⟨(-190402171445 : ℚ) / 288230376151711744, (380804342895 : ℚ) / 576460752303423488⟩, ⟨(-2041211699 : ℚ) / 4503599627370496, (261275097469 : ℚ) / 576460752303423488⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state100, box100⟩

end ABCFlow.Leg4Tangent.Q2
