/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-455774164059 : ℚ) / 1152921504606846976, (455774161819 : ℚ) / 1152921504606846976⟩, ⟨(-79793505417 : ℚ) / 1152921504606846976, (79793505401 : ℚ) / 1152921504606846976⟩, ⟨(-48171361585 : ℚ) / 1152921504606846976, (48171361595 : ℚ) / 1152921504606846976⟩], ![⟨(-3888754007157 : ℚ) / 1152921504606846976, (1898805667 : ℚ) / 562949953421312⟩, ⟨(-647665559515 : ℚ) / 1152921504606846976, (316242949 : ℚ) / 562949953421312⟩, ⟨(-24354277021 : ℚ) / 72057594037927936, (389668432309 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state92, box92⟩

end ABCFlow.Leg4Tangent.Q0
