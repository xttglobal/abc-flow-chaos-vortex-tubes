/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-549115 : ℚ) / 288230376151711744, (68639 : ℚ) / 36028797018963968⟩, ⟨(-1658657 : ℚ) / 1152921504606846976, (103665 : ℚ) / 72057594037927936⟩, ⟨(-172513 : ℚ) / 576460752303423488, (345027 : ℚ) / 1152921504606846976⟩], ![⟨(-545890615 : ℚ) / 1152921504606846976, (545890625 : ℚ) / 1152921504606846976⟩, ⟨(-405821015 : ℚ) / 1152921504606846976, (405821009 : ℚ) / 1152921504606846976⟩, ⟨(-70749073 : ℚ) / 1152921504606846976, (35374537 : ℚ) / 576460752303423488⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state27, box27⟩

end ABCFlow.Leg3Tangent.Q2
