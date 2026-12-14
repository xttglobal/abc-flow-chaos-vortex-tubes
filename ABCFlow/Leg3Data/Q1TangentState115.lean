/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-565601899037 : ℚ) / 1152921504606846976, (565601899631 : ℚ) / 1152921504606846976⟩, ⟨(-137236220973 : ℚ) / 288230376151711744, (68618110489 : ℚ) / 144115188075855872⟩, ⟨(-311520805609 : ℚ) / 1152921504606846976, (311520805625 : ℚ) / 1152921504606846976⟩], ![⟨(-69022628693 : ℚ) / 18014398509481984, (4417448236979 : ℚ) / 1152921504606846976⟩, ⟨(-4063906030945 : ℚ) / 1152921504606846976, (126997063467 : ℚ) / 36028797018963968⟩, ⟨(-141186736573 : ℚ) / 72057594037927936, (2258987785175 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state115, box115⟩

end ABCFlow.Leg3Tangent.Q1
