/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-1221570613 : ℚ) / 576460752303423488, (305392627 : ℚ) / 144115188075855872⟩, ⟨(-59887335 : ℚ) / 576460752303423488, (7485917 : ℚ) / 72057594037927936⟩, ⟨(-27518733 : ℚ) / 288230376151711744, (55037465 : ℚ) / 576460752303423488⟩], ![⟨(-4548190809 : ℚ) / 72057594037927936, (72771053001 : ℚ) / 1152921504606846976⟩, ⟨(-1378978961 : ℚ) / 576460752303423488, (1378978961 : ℚ) / 576460752303423488⟩, ⟨(-1266696115 : ℚ) / 576460752303423488, (316674029 : ℚ) / 144115188075855872⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state62, box62⟩

end ABCFlow.Leg6Tangent.Q3
