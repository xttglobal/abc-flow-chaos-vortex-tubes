/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-140884409373 : ℚ) / 576460752303423488, (281768819079 : ℚ) / 1152921504606846976⟩, ⟨(-88038820255 : ℚ) / 1152921504606846976, (11004852533 : ℚ) / 144115188075855872⟩, ⟨(-32245306717 : ℚ) / 576460752303423488, (64490613429 : ℚ) / 1152921504606846976⟩], ![⟨(-133286171553 : ℚ) / 72057594037927936, (2132578745389 : ℚ) / 1152921504606846976⟩, ⟨(-637673647055 : ℚ) / 1152921504606846976, (637673647049 : ℚ) / 1152921504606846976⟩, ⟨(-466663843819 : ℚ) / 1152921504606846976, (466663843827 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state86, box86⟩

end ABCFlow.Leg8Tangent.Q3
