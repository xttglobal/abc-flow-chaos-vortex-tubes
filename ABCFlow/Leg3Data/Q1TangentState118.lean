/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1221606825699 : ℚ) / 1152921504606846976, (76350426643 : ℚ) / 72057594037927936⟩, ⟨(-772309406331 : ℚ) / 1152921504606846976, (772309406361 : ℚ) / 1152921504606846976⟩, ⟨(-148710345283 : ℚ) / 576460752303423488, (74355172645 : ℚ) / 288230376151711744⟩], ![⟨(-4628906684991 : ℚ) / 576460752303423488, (4628906685315 : ℚ) / 576460752303423488⟩, ⟨(-5694183992641 : ℚ) / 1152921504606846976, (88971624885 : ℚ) / 18014398509481984⟩, ⟨(-2155372776003 : ℚ) / 1152921504606846976, (269421597001 : ℚ) / 144115188075855872⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state118, box118⟩

end ABCFlow.Leg3Tangent.Q1
