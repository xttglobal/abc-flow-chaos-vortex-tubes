/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-168822489647 : ℚ) / 1152921504606846976, (10551405581 : ℚ) / 72057594037927936⟩, ⟨(-29345963865 : ℚ) / 576460752303423488, (1834122741 : ℚ) / 36028797018963968⟩, ⟨(-48263270741 : ℚ) / 1152921504606846976, (48263270757 : ℚ) / 1152921504606846976⟩], ![⟨(-793526656891 : ℚ) / 576460752303423488, (1587053315027 : ℚ) / 1152921504606846976⟩, ⟨(-65532616129 : ℚ) / 144115188075855872, (262130464517 : ℚ) / 576460752303423488⟩, ⟨(-215323462083 : ℚ) / 576460752303423488, (215323462083 : ℚ) / 576460752303423488⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state85, box85⟩

end ABCFlow.Leg3Tangent.Q0
