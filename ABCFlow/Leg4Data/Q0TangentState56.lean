/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1525326457 : ℚ) / 1152921504606846976, (23833209 : ℚ) / 18014398509481984⟩, ⟨(-538689193 : ℚ) / 1152921504606846976, (538689181 : ℚ) / 1152921504606846976⟩, ⟨(-110853787 : ℚ) / 288230376151711744, (221707575 : ℚ) / 576460752303423488⟩], ![⟨(-48412479975 : ℚ) / 576460752303423488, (96824959451 : ℚ) / 1152921504606846976⟩, ⟨(-6865770783 : ℚ) / 1152921504606846976, (6865770783 : ℚ) / 1152921504606846976⟩, ⟨(-5193799135 : ℚ) / 1152921504606846976, (1298449783 : ℚ) / 288230376151711744⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state56, box56⟩

end ABCFlow.Leg4Tangent.Q0
