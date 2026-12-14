/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-1157333209 : ℚ) / 288230376151711744, (4629333001 : ℚ) / 1152921504606846976⟩, ⟨(-144095897 : ℚ) / 72057594037927936, (2305534351 : ℚ) / 1152921504606846976⟩, ⟨(-2152103361 : ℚ) / 1152921504606846976, (2152103363 : ℚ) / 1152921504606846976⟩], ![⟨(-150494445981 : ℚ) / 1152921504606846976, (37623611777 : ℚ) / 288230376151711744⟩, ⟨(-21107414965 : ℚ) / 1152921504606846976, (2638426871 : ℚ) / 144115188075855872⟩, ⟨(-19259910919 : ℚ) / 1152921504606846976, (2407488865 : ℚ) / 144115188075855872⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state59, box59⟩

end ABCFlow.Leg8Tangent.Q1
