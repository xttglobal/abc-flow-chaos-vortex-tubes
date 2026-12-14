/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-16337883709 : ℚ) / 288230376151711744, (32675767171 : ℚ) / 576460752303423488⟩, ⟨(-5333291757 : ℚ) / 144115188075855872, (42666334045 : ℚ) / 1152921504606846976⟩, ⟨(-54698688871 : ℚ) / 1152921504606846976, (54698688867 : ℚ) / 1152921504606846976⟩], ![⟨(-256983203159 : ℚ) / 576460752303423488, (128491601537 : ℚ) / 288230376151711744⟩, ⟨(-9697403179 : ℚ) / 36028797018963968, (38789612715 : ℚ) / 144115188075855872⟩, ⟨(-99014414609 : ℚ) / 288230376151711744, (396057658425 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state77, box77⟩

end ABCFlow.Leg8Tangent.Q2
