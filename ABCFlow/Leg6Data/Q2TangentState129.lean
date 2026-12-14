/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-70423810343 : ℚ) / 144115188075855872, (140847621951 : ℚ) / 288230376151711744⟩, ⟨(-81149510641 : ℚ) / 1152921504606846976, (20287377713 : ℚ) / 288230376151711744⟩, ⟨(-56842321015 : ℚ) / 1152921504606846976, (56842321013 : ℚ) / 1152921504606846976⟩], ![⟨(-8660694640441 : ℚ) / 1152921504606846976, (2165173660865 : ℚ) / 288230376151711744⟩, ⟨(-168946381507 : ℚ) / 288230376151711744, (5279574423 : ℚ) / 9007199254740992⟩, ⟨(-179789466553 : ℚ) / 576460752303423488, (22473683319 : ℚ) / 72057594037927936⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state129, box129⟩

end ABCFlow.Leg6Tangent.Q2
