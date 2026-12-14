/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-184344351265 : ℚ) / 1152921504606846976, (184344351837 : ℚ) / 1152921504606846976⟩, ⟨(-8670253477 : ℚ) / 144115188075855872, (69362027833 : ℚ) / 1152921504606846976⟩, ⟨(-62805750387 : ℚ) / 1152921504606846976, (15701437593 : ℚ) / 288230376151711744⟩], ![⟨(-1498476825391 : ℚ) / 1152921504606846976, (1498476826153 : ℚ) / 1152921504606846976⟩, ⟨(-537172144589 : ℚ) / 1152921504606846976, (537172144577 : ℚ) / 1152921504606846976⟩, ⟨(-485868130141 : ℚ) / 1152921504606846976, (121467032539 : ℚ) / 288230376151711744⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state84, box84⟩

end ABCFlow.N0ReturnTangent.Q1
