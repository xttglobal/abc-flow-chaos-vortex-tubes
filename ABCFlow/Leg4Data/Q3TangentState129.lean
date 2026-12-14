/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-5961784186687 : ℚ) / 1152921504606846976, (2980892091517 : ℚ) / 576460752303423488⟩, ⟨(-770265413931 : ℚ) / 1152921504606846976, (192566353483 : ℚ) / 288230376151711744⟩, ⟨(-108137187277 : ℚ) / 576460752303423488, (27034296819 : ℚ) / 144115188075855872⟩], ![⟨(-10169613039271 : ℚ) / 288230376151711744, (40678452159405 : ℚ) / 1152921504606846976⟩, ⟨(-2569534426137 : ℚ) / 576460752303423488, (2569534426137 : ℚ) / 576460752303423488⟩, ⟨(-1417681983725 : ℚ) / 1152921504606846976, (1417681983723 : ℚ) / 1152921504606846976⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state129, box129⟩

end ABCFlow.Leg4Tangent.Q3
