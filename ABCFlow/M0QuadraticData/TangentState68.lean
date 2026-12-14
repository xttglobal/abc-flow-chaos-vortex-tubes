/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State68
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-55199135647 : ℚ) / 576460752303423488, (27599567553 : ℚ) / 288230376151711744⟩, ⟨(-111024748777 : ℚ) / 1152921504606846976, (111024748773 : ℚ) / 1152921504606846976⟩, ⟨(-49256632865 : ℚ) / 576460752303423488, (98513265733 : ℚ) / 1152921504606846976⟩], ![⟨(-2635452355049 : ℚ) / 1152921504606846976, (2635452353293 : ℚ) / 1152921504606846976⟩, ⟨(-948995542119 : ℚ) / 1152921504606846976, (948995542117 : ℚ) / 1152921504606846976⟩, ⟨(-416411284243 : ℚ) / 576460752303423488, (832822568481 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨M0QuadraticTrace.state68, box68⟩

end ABCFlow.M0QuadraticTangentTrace
