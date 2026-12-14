/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-21454400515 : ℚ) / 1152921504606846976, (21454400747 : ℚ) / 1152921504606846976⟩, ⟨(-16134507469 : ℚ) / 576460752303423488, (16134507477 : ℚ) / 576460752303423488⟩, ⟨(-24847252219 : ℚ) / 1152921504606846976, (24847252217 : ℚ) / 1152921504606846976⟩], ![⟨(-218471219873 : ℚ) / 1152921504606846976, (27308902389 : ℚ) / 144115188075855872⟩, ⟨(-252748008851 : ℚ) / 1152921504606846976, (252748008831 : ℚ) / 1152921504606846976⟩, ⟨(-48342774335 : ℚ) / 288230376151711744, (48342774335 : ℚ) / 288230376151711744⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state72, box72⟩

end ABCFlow.N0ReturnTangent.Q3
