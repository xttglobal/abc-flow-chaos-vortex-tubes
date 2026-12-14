/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-11078057417 : ℚ) / 1152921504606846976, (11078056889 : ℚ) / 1152921504606846976⟩, ⟨(-11704666913 : ℚ) / 1152921504606846976, (2926166727 : ℚ) / 288230376151711744⟩, ⟨(-9895173649 : ℚ) / 1152921504606846976, (9895173651 : ℚ) / 1152921504606846976⟩], ![⟨(-49123323319 : ℚ) / 288230376151711744, (24561661707 : ℚ) / 144115188075855872⟩, ⟨(-101259795721 : ℚ) / 1152921504606846976, (101259795715 : ℚ) / 1152921504606846976⟩, ⟨(-85142883179 : ℚ) / 1152921504606846976, (21285720795 : ℚ) / 288230376151711744⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state66, box66⟩

end ABCFlow.Leg2Tangent.Q0
