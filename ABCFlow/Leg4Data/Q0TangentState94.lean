/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-143358006713 : ℚ) / 288230376151711744, (143358006021 : ℚ) / 288230376151711744⟩, ⟨(-10256062833 : ℚ) / 144115188075855872, (10256062831 : ℚ) / 144115188075855872⟩, ⟨(-25304447013 : ℚ) / 576460752303423488, (12652223509 : ℚ) / 288230376151711744⟩], ![⟨(-1221445040715 : ℚ) / 288230376151711744, (4885780161445 : ℚ) / 1152921504606846976⟩, ⟨(-331549485879 : ℚ) / 576460752303423488, (663098971795 : ℚ) / 1152921504606846976⟩, ⟨(-101588318751 : ℚ) / 288230376151711744, (203176637489 : ℚ) / 576460752303423488⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state94, box94⟩

end ABCFlow.Leg4Tangent.Q0
