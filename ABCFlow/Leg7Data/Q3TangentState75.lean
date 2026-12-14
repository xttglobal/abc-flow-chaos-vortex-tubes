/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-45213327119 : ℚ) / 1152921504606846976, (22606663447 : ℚ) / 576460752303423488⟩, ⟨(-13099428829 : ℚ) / 288230376151711744, (52397715319 : ℚ) / 1152921504606846976⟩, ⟨(-21733992825 : ℚ) / 576460752303423488, (2716749103 : ℚ) / 72057594037927936⟩], ![⟨(-402809005011 : ℚ) / 1152921504606846976, (402809005815 : ℚ) / 1152921504606846976⟩, ⟨(-403708329101 : ℚ) / 1152921504606846976, (403708329111 : ℚ) / 1152921504606846976⟩, ⟨(-166469499193 : ℚ) / 576460752303423488, (166469499197 : ℚ) / 576460752303423488⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state75, box75⟩

end ABCFlow.Leg7Tangent.Q3
