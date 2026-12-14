/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-29641847 : ℚ) / 144115188075855872, (237134949 : ℚ) / 1152921504606846976⟩, ⟨(-6144485 : ℚ) / 144115188075855872, (49155885 : ℚ) / 1152921504606846976⟩, ⟨(-41085623 : ℚ) / 1152921504606846976, (41085621 : ℚ) / 1152921504606846976⟩], ![⟨(-25411965743 : ℚ) / 1152921504606846976, (1588247833 : ℚ) / 72057594037927936⟩, ⟨(-843608265 : ℚ) / 576460752303423488, (1687216511 : ℚ) / 1152921504606846976⟩, ⟨(-920019943 : ℚ) / 1152921504606846976, (920019943 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state48, box48⟩

end ABCFlow.Leg3Tangent.Q3
