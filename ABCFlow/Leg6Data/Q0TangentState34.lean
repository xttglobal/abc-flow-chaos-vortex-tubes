/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-12773545 : ℚ) / 288230376151711744, (1596693 : ℚ) / 36028797018963968⟩, ⟨(-42473925 : ℚ) / 1152921504606846976, (10618481 : ℚ) / 288230376151711744⟩, ⟨(-7421121 : ℚ) / 288230376151711744, (29684483 : ℚ) / 1152921504606846976⟩], ![⟨(-1308033733 : ℚ) / 1152921504606846976, (1308033703 : ℚ) / 1152921504606846976⟩, ⟨(-1186916325 : ℚ) / 1152921504606846976, (1186916309 : ℚ) / 1152921504606846976⟩, ⟨(-440568801 : ℚ) / 576460752303423488, (440568799 : ℚ) / 576460752303423488⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state34, box34⟩

end ABCFlow.Leg6Tangent.Q0
