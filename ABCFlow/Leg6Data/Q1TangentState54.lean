/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-102546287 : ℚ) / 144115188075855872, (820370289 : ℚ) / 1152921504606846976⟩, ⟨(-34442117 : ℚ) / 576460752303423488, (34442115 : ℚ) / 576460752303423488⟩, ⟨(-51298237 : ℚ) / 576460752303423488, (102596469 : ℚ) / 1152921504606846976⟩], ![⟨(-1553050007 : ℚ) / 72057594037927936, (24848800051 : ℚ) / 1152921504606846976⟩, ⟨(-519147049 : ℚ) / 288230376151711744, (129786763 : ℚ) / 72057594037927936⟩, ⟨(-98426913 : ℚ) / 36028797018963968, (1574830611 : ℚ) / 576460752303423488⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state54, box54⟩

end ABCFlow.Leg6Tangent.Q1
