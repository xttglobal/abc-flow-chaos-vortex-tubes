/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-979465442727 : ℚ) / 288230376151711744, (1958930885513 : ℚ) / 576460752303423488⟩, ⟨(-114355786525 : ℚ) / 144115188075855872, (914846292199 : ℚ) / 1152921504606846976⟩, ⟨(-300973980827 : ℚ) / 1152921504606846976, (150486990415 : ℚ) / 576460752303423488⟩], ![⟨(-13353301688631 : ℚ) / 576460752303423488, (26706603377561 : ℚ) / 1152921504606846976⟩, ⟨(-6102168522417 : ℚ) / 1152921504606846976, (190692766325 : ℚ) / 36028797018963968⟩, ⟨(-123380240191 : ℚ) / 72057594037927936, (1974083843043 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state125, box125⟩

end ABCFlow.Leg4Tangent.Q2
