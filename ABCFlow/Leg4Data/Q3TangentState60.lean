/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-527119457 : ℚ) / 144115188075855872, (263559541 : ℚ) / 72057594037927936⟩, ⟨(-1033280317 : ℚ) / 576460752303423488, (1033280313 : ℚ) / 576460752303423488⟩, ⟨(-963982823 : ℚ) / 576460752303423488, (963982823 : ℚ) / 576460752303423488⟩], ![⟨(-173071626867 : ℚ) / 1152921504606846976, (86535814419 : ℚ) / 576460752303423488⟩, ⟨(-21760390791 : ℚ) / 1152921504606846976, (21760390793 : ℚ) / 1152921504606846976⟩, ⟨(-19893578661 : ℚ) / 1152921504606846976, (19893578659 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state60, box60⟩

end ABCFlow.Leg4Tangent.Q3
