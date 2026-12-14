/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-323257969775 : ℚ) / 1152921504606846976, (161628984829 : ℚ) / 576460752303423488⟩, ⟨(-76935431749 : ℚ) / 1152921504606846976, (76935431751 : ℚ) / 1152921504606846976⟩, ⟨(-24134390709 : ℚ) / 576460752303423488, (12067195353 : ℚ) / 288230376151711744⟩], ![⟨(-652909401933 : ℚ) / 288230376151711744, (1305818804105 : ℚ) / 576460752303423488⟩, ⟨(-37138235251 : ℚ) / 72057594037927936, (594211764015 : ℚ) / 1152921504606846976⟩, ⟨(-372293465287 : ℚ) / 1152921504606846976, (372293465289 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state88, box88⟩

end ABCFlow.N0ReturnTangent.Q0
