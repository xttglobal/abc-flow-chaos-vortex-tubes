/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-306453 : ℚ) / 1152921504606846976, (76613 : ℚ) / 288230376151711744⟩, ⟨(-106809 : ℚ) / 576460752303423488, (213613 : ℚ) / 1152921504606846976⟩, ⟨(-27019 : ℚ) / 288230376151711744, (108075 : ℚ) / 1152921504606846976⟩], ![⟨(-17994959 : ℚ) / 288230376151711744, (71979835 : ℚ) / 1152921504606846976⟩, ⟨(-6288457 : ℚ) / 144115188075855872, (50307659 : ℚ) / 1152921504606846976⟩, ⟨(-25506777 : ℚ) / 1152921504606846976, (25506777 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state14, box14⟩

end ABCFlow.N0ReturnTangent.Q2
