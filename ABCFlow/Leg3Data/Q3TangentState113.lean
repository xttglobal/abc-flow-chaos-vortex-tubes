/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-44996066029 : ℚ) / 144115188075855872, (179984264317 : ℚ) / 576460752303423488⟩, ⟨(-450776255743 : ℚ) / 1152921504606846976, (450776255735 : ℚ) / 1152921504606846976⟩, ⟨(-333000267617 : ℚ) / 1152921504606846976, (333000267587 : ℚ) / 1152921504606846976⟩], ![⟨(-2932907876241 : ℚ) / 1152921504606846976, (91653371101 : ℚ) / 36028797018963968⟩, ⟨(-3371807818001 : ℚ) / 1152921504606846976, (3371807817995 : ℚ) / 1152921504606846976⟩, ⟨(-1212020565929 : ℚ) / 576460752303423488, (2424041131805 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state113, box113⟩

end ABCFlow.Leg3Tangent.Q3
