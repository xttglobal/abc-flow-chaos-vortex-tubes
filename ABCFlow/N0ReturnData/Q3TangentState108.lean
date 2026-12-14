/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-44283277279 : ℚ) / 144115188075855872, (22141638665 : ℚ) / 72057594037927936⟩, ⟨(-142196855169 : ℚ) / 576460752303423488, (142196855175 : ℚ) / 576460752303423488⟩, ⟨(-13782936591 : ℚ) / 72057594037927936, (55131746363 : ℚ) / 288230376151711744⟩], ![⟨(-2700607351469 : ℚ) / 1152921504606846976, (337575918773 : ℚ) / 144115188075855872⟩, ⟨(-1896174695533 : ℚ) / 1152921504606846976, (948087347765 : ℚ) / 576460752303423488⟩, ⟨(-1392163578319 : ℚ) / 1152921504606846976, (1392163578317 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state108, box108⟩

end ABCFlow.N0ReturnTangent.Q3
