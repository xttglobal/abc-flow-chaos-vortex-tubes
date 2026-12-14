/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-4478730550547 : ℚ) / 1152921504606846976, (559841318835 : ℚ) / 144115188075855872⟩, ⟨(-867341749017 : ℚ) / 1152921504606846976, (867341749017 : ℚ) / 1152921504606846976⟩, ⟨(-68566500011 : ℚ) / 288230376151711744, (274266000047 : ℚ) / 1152921504606846976⟩], ![⟨(-30518430389739 : ℚ) / 1152921504606846976, (7629607597519 : ℚ) / 288230376151711744⟩, ⟨(-722822351671 : ℚ) / 144115188075855872, (722822351669 : ℚ) / 144115188075855872⟩, ⟨(-449455973855 : ℚ) / 288230376151711744, (112363993463 : ℚ) / 72057594037927936⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state126, box126⟩

end ABCFlow.Leg4Tangent.Q2
