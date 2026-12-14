/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-195738201737 : ℚ) / 576460752303423488, (97869100421 : ℚ) / 288230376151711744⟩, ⟨(-450157911621 : ℚ) / 1152921504606846976, (112539477907 : ℚ) / 288230376151711744⟩, ⟨(-194496460085 : ℚ) / 576460752303423488, (48624115021 : ℚ) / 144115188075855872⟩], ![⟨(-3008374814307 : ℚ) / 1152921504606846976, (3008374815453 : ℚ) / 1152921504606846976⟩, ⟨(-1540096396687 : ℚ) / 576460752303423488, (3080192793381 : ℚ) / 1152921504606846976⟩, ⟨(-2565222359701 : ℚ) / 1152921504606846976, (2565222359695 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state113, box113⟩

end ABCFlow.Leg4Tangent.Q3
