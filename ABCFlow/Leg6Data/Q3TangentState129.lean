/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-565898016487 : ℚ) / 1152921504606846976, (565898015089 : ℚ) / 1152921504606846976⟩, ⟨(-40629576555 : ℚ) / 576460752303423488, (20314788277 : ℚ) / 288230376151711744⟩, ⟨(-56947129279 : ℚ) / 1152921504606846976, (28473564639 : ℚ) / 576460752303423488⟩], ![⟨(-8700449500741 : ℚ) / 1152921504606846976, (8700449500373 : ℚ) / 1152921504606846976⟩, ⟨(-165388483 : ℚ) / 281474976710656, (338715613171 : ℚ) / 576460752303423488⟩, ⟨(-45089255413 : ℚ) / 144115188075855872, (180357021651 : ℚ) / 576460752303423488⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state129, box129⟩

end ABCFlow.Leg6Tangent.Q3
