/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-1907075 : ℚ) / 576460752303423488, (953539 : ℚ) / 288230376151711744⟩, ⟨(-676017 : ℚ) / 288230376151711744, (2704079 : ℚ) / 1152921504606846976⟩, ⟨(-314081 : ℚ) / 576460752303423488, (314081 : ℚ) / 576460752303423488⟩], ![⟨(-196472035 : ℚ) / 288230376151711744, (785888149 : ℚ) / 1152921504606846976⟩, ⟨(-268100157 : ℚ) / 576460752303423488, (536200325 : ℚ) / 1152921504606846976⟩, ⟨(-48682787 : ℚ) / 576460752303423488, (48682787 : ℚ) / 576460752303423488⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state29, box29⟩

end ABCFlow.N0ReturnTangent.Q1
