/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-482703 : ℚ) / 1152921504606846976, (30169 : ℚ) / 72057594037927936⟩, ⟨(-387137 : ℚ) / 1152921504606846976, (387135 : ℚ) / 1152921504606846976⟩, ⟨(-23041 : ℚ) / 288230376151711744, (92161 : ℚ) / 1152921504606846976⟩], ![⟨(-137420329 : ℚ) / 1152921504606846976, (34355083 : ℚ) / 288230376151711744⟩, ⟨(-13781379 : ℚ) / 144115188075855872, (13781379 : ℚ) / 144115188075855872⟩, ⟨(-25482103 : ℚ) / 1152921504606846976, (25482103 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state19, box19⟩

end ABCFlow.Leg4Tangent.Q2
