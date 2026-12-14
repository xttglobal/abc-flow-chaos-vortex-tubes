/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-2681035749 : ℚ) / 288230376151711744, (2681035193 : ℚ) / 288230376151711744⟩, ⟨(-2262988323 : ℚ) / 288230376151711744, (9051953285 : ℚ) / 1152921504606846976⟩, ⟨(-4287664709 : ℚ) / 576460752303423488, (8575329419 : ℚ) / 1152921504606846976⟩], ![⟨(-206592140849 : ℚ) / 1152921504606846976, (103296070829 : ℚ) / 576460752303423488⟩, ⟨(-74662761849 : ℚ) / 1152921504606846976, (18665690463 : ℚ) / 288230376151711744⟩, ⟨(-70309004033 : ℚ) / 1152921504606846976, (70309004035 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state64, box64⟩

end ABCFlow.N0ReturnTangent.Q2
