/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-330247 : ℚ) / 1152921504606846976, (330255 : ℚ) / 1152921504606846976⟩, ⟨(-118923 : ℚ) / 576460752303423488, (118917 : ℚ) / 576460752303423488⟩, ⟨(-42821 : ℚ) / 576460752303423488, (10705 : ℚ) / 144115188075855872⟩], ![⟨(-47487485 : ℚ) / 576460752303423488, (47487487 : ℚ) / 576460752303423488⟩, ⟨(-34242503 : ℚ) / 576460752303423488, (4280313 : ℚ) / 72057594037927936⟩, ⟨(-24572301 : ℚ) / 1152921504606846976, (24572303 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state16, box16⟩

end ABCFlow.Leg4Tangent.Q3
