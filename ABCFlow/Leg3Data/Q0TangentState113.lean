/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-355475138687 : ℚ) / 1152921504606846976, (355475138439 : ℚ) / 1152921504606846976⟩, ⟨(-111188430433 : ℚ) / 288230376151711744, (111188430431 : ℚ) / 288230376151711744⟩, ⟨(-163367759161 : ℚ) / 576460752303423488, (20420969897 : ℚ) / 72057594037927936⟩], ![⟨(-2883027258167 : ℚ) / 1152921504606846976, (2883027259069 : ℚ) / 1152921504606846976⟩, ⟨(-3310294694485 : ℚ) / 1152921504606846976, (3310294694481 : ℚ) / 1152921504606846976⟩, ⟨(-2366442320439 : ℚ) / 1152921504606846976, (2366442320423 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state113, box113⟩

end ABCFlow.Leg3Tangent.Q0
