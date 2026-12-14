/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-214531341 : ℚ) / 1125899906842624, (219680093193 : ℚ) / 1152921504606846976⟩, ⟨(-67820943445 : ℚ) / 1152921504606846976, (67820943441 : ℚ) / 1152921504606846976⟩, ⟨(-49444844655 : ℚ) / 1152921504606846976, (24722422329 : ℚ) / 576460752303423488⟩], ![⟨(-483799196579 : ℚ) / 288230376151711744, (1935196785229 : ℚ) / 1152921504606846976⟩, ⟨(-17804198329 : ℚ) / 36028797018963968, (284867173269 : ℚ) / 576460752303423488⟩, ⟨(-414936723067 : ℚ) / 1152921504606846976, (103734180765 : ℚ) / 288230376151711744⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state86, box86⟩

end ABCFlow.Leg2Tangent.Q3
