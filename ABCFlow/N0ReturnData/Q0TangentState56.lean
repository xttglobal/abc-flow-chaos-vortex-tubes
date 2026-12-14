/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-62156763 : ℚ) / 36028797018963968, (248627043 : ℚ) / 144115188075855872⟩, ⟨(-785079693 : ℚ) / 1152921504606846976, (785079693 : ℚ) / 1152921504606846976⟩, ⟨(-639750895 : ℚ) / 1152921504606846976, (639750895 : ℚ) / 1152921504606846976⟩], ![⟨(-96912756703 : ℚ) / 1152921504606846976, (24228189263 : ℚ) / 288230376151711744⟩, ⟨(-4342274445 : ℚ) / 576460752303423488, (8684548895 : ℚ) / 1152921504606846976⟩, ⟨(-6619531195 : ℚ) / 1152921504606846976, (6619531195 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state56, box56⟩

end ABCFlow.N0ReturnTangent.Q0
