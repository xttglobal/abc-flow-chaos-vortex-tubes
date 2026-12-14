/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-349265517813 : ℚ) / 576460752303423488, (698531033769 : ℚ) / 1152921504606846976⟩, ⟨(-27498470069 : ℚ) / 1152921504606846976, (27498470065 : ℚ) / 1152921504606846976⟩, ⟨(-10526549261 : ℚ) / 1152921504606846976, (10526549259 : ℚ) / 1152921504606846976⟩], ![⟨(-2802320254275 : ℚ) / 288230376151711744, (11209281016611 : ℚ) / 1152921504606846976⟩, ⟨(-83821326797 : ℚ) / 288230376151711744, (83821326791 : ℚ) / 288230376151711744⟩, ⟨(-2203815121 : ℚ) / 36028797018963968, (70522083871 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state120, box120⟩

end ABCFlow.Leg6Tangent.Q3
