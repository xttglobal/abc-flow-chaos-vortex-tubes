/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-241603728951 : ℚ) / 576460752303423488, (483207455001 : ℚ) / 1152921504606846976⟩, ⟨(-483329559967 : ℚ) / 1152921504606846976, (483329559973 : ℚ) / 1152921504606846976⟩, ⟨(-444315057627 : ℚ) / 1152921504606846976, (444315057611 : ℚ) / 1152921504606846976⟩], ![⟨(-1761661597585 : ℚ) / 576460752303423488, (3523323195481 : ℚ) / 1152921504606846976⟩, ⟨(-783838541659 : ℚ) / 288230376151711744, (3135354166631 : ℚ) / 1152921504606846976⟩, ⟨(-1374987556515 : ℚ) / 576460752303423488, (2749975113043 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state111, box111⟩

end ABCFlow.Leg7Tangent.Q1
