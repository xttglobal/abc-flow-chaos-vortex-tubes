/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-98096199327 : ℚ) / 1152921504606846976, (98096199033 : ℚ) / 1152921504606846976⟩, ⟨(-35981183349 : ℚ) / 1152921504606846976, (35981183335 : ℚ) / 1152921504606846976⟩, ⟨(-155766667 : ℚ) / 576460752303423488, (311533331 : ℚ) / 1152921504606846976⟩], ![⟨(-200211295021 : ℚ) / 144115188075855872, (1601690360105 : ℚ) / 1152921504606846976⟩, ⟨(-286708443131 : ℚ) / 576460752303423488, (573416886211 : ℚ) / 1152921504606846976⟩, ⟨(-975279423 : ℚ) / 288230376151711744, (1950558845 : ℚ) / 576460752303423488⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state107, box107⟩

end ABCFlow.Leg6Tangent.Q3
