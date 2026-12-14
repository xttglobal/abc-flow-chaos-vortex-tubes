/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-14422825085 : ℚ) / 1152921504606846976, (7211412583 : ℚ) / 576460752303423488⟩, ⟨(-2626948701 : ℚ) / 144115188075855872, (21015589607 : ℚ) / 1152921504606846976⟩, ⟨(-18458043333 : ℚ) / 1152921504606846976, (9229021667 : ℚ) / 576460752303423488⟩], ![⟨(-52384919007 : ℚ) / 288230376151711744, (104769838117 : ℚ) / 576460752303423488⟩, ⟨(-174428515823 : ℚ) / 1152921504606846976, (174428515825 : ℚ) / 1152921504606846976⟩, ⟨(-152243157613 : ℚ) / 1152921504606846976, (152243157611 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state70, box70⟩

end ABCFlow.Leg4Tangent.Q2
