/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-5092057769 : ℚ) / 18014398509481984, (325891695169 : ℚ) / 1152921504606846976⟩, ⟨(-19440288275 : ℚ) / 288230376151711744, (38880576549 : ℚ) / 576460752303423488⟩, ⟨(-24403646719 : ℚ) / 576460752303423488, (48807293435 : ℚ) / 1152921504606846976⟩], ![⟨(-1319281055535 : ℚ) / 576460752303423488, (659640527959 : ℚ) / 288230376151711744⟩, ⟨(-301057078789 : ℚ) / 576460752303423488, (602114157573 : ℚ) / 1152921504606846976⟩, ⟨(-188704419239 : ℚ) / 576460752303423488, (377408838481 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state88, box88⟩

end ABCFlow.N0ReturnTangent.Q2
