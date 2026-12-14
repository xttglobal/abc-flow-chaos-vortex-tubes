/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-6685903955 : ℚ) / 1152921504606846976, (6685903895 : ℚ) / 1152921504606846976⟩, ⟨(-3899198275 : ℚ) / 576460752303423488, (974799579 : ℚ) / 144115188075855872⟩, ⟨(-307986533 : ℚ) / 576460752303423488, (615973057 : ℚ) / 1152921504606846976⟩], ![⟨(-61862059643 : ℚ) / 576460752303423488, (123724119235 : ℚ) / 1152921504606846976⟩, ⟨(-124658557247 : ℚ) / 1152921504606846976, (31164639311 : ℚ) / 288230376151711744⟩, ⟨(-9890503401 : ℚ) / 1152921504606846976, (4945251699 : ℚ) / 576460752303423488⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state90, box90⟩

end ABCFlow.Leg6Tangent.Q0
