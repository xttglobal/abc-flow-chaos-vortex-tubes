/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-362837 : ℚ) / 288230376151711744, (362837 : ℚ) / 288230376151711744⟩, ⟨(-6575 : ℚ) / 4503599627370496, (1683213 : ℚ) / 1152921504606846976⟩, ⟨(-30955 : ℚ) / 72057594037927936, (30955 : ℚ) / 72057594037927936⟩], ![⟨(-8345641 : ℚ) / 576460752303423488, (16691285 : ℚ) / 1152921504606846976⟩, ⟨(-9552793 : ℚ) / 576460752303423488, (19105589 : ℚ) / 1152921504606846976⟩, ⟨(-1579717 : ℚ) / 288230376151711744, (1579717 : ℚ) / 288230376151711744⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state19, box19⟩

end ABCFlow.Leg6Tangent.Q3
