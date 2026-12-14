/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-12949824399 : ℚ) / 1152921504606846976, (3237456063 : ℚ) / 288230376151711744⟩, ⟨(-7701074445 : ℚ) / 576460752303423488, (15402148883 : ℚ) / 1152921504606846976⟩, ⟨(-305557495 : ℚ) / 1152921504606846976, (152778747 : ℚ) / 576460752303423488⟩], ![⟨(-227340844871 : ℚ) / 1152921504606846976, (227340844893 : ℚ) / 1152921504606846976⟩, ⟨(-246240304097 : ℚ) / 1152921504606846976, (246240304075 : ℚ) / 1152921504606846976⟩, ⟨(-4865090429 : ℚ) / 1152921504606846976, (2432545215 : ℚ) / 576460752303423488⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state96, box96⟩

end ABCFlow.Leg6Tangent.Q3
