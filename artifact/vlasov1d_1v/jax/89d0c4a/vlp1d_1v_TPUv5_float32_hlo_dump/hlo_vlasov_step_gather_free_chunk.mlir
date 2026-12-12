HloModule jit_run_chunk, entry_computation_layout={(f32[128]{0}, f32[128]{0}, f32[65]{0}, s32[6]{0}, f32[128]{0}, /*index=5*/f32[128]{0}, f32[128,128]{1,0}, f32[128]{0}, f32[], s32[])->(f32[128]{0}, f32[128]{0}, f32[65]{0}, s32[6]{0}, f32[128]{0}, /*index=5*/f32[128]{0}, f32[128,128]{1,0}, f32[128]{0}, f32[], s32[])}

_roll_static.1 {
  Arg_0.1 = f32[128,14]{1,0} parameter(0)
  slice.3 = f32[126,14]{1,0} slice(Arg_0.1), slice={[2:128], [0:14]}
  slice.4 = f32[2,14]{1,0} slice(Arg_0.1), slice={[0:2], [0:14]}
  ROOT concatenate.1 = f32[128,14]{1,0} concatenate(slice.3, slice.4), dimensions={0}
}

_roll_static_0.2 {
  Arg_0.3 = f32[128,50]{1,0} parameter(0)
  slice.8 = f32[127,50]{1,0} slice(Arg_0.3), slice={[1:128], [0:50]}
  slice.9 = f32[1,50]{1,0} slice(Arg_0.3), slice={[0:1], [0:50]}
  ROOT concatenate.3 = f32[128,50]{1,0} concatenate(slice.8, slice.9), dimensions={0}
}

_roll_static_1.3 {
  ROOT Arg_0.5 = f32[128,50]{1,0} parameter(0)
}

_roll_static_2.4 {
  Arg_0.7 = f32[128,14]{1,0} parameter(0)
  slice.14 = f32[1,14]{1,0} slice(Arg_0.7), slice={[127:128], [0:14]}
  slice.15 = f32[127,14]{1,0} slice(Arg_0.7), slice={[0:127], [0:14]}
  ROOT concatenate.5 = f32[128,14]{1,0} concatenate(slice.14, slice.15), dimensions={0}
}

_roll_static_3.5 {
  Arg_0.9 = f32[128,128]{1,0} parameter(0)
  slice.18 = f32[126,128]{1,0} slice(Arg_0.9), slice={[2:128], [0:128]}
  slice.19 = f32[2,128]{1,0} slice(Arg_0.9), slice={[0:2], [0:128]}
  ROOT concatenate.8 = f32[128,128]{1,0} concatenate(slice.18, slice.19), dimensions={0}
}

_roll_static_4.6 {
  Arg_0.11 = f32[128,128]{1,0} parameter(0)
  slice.22 = f32[127,128]{1,0} slice(Arg_0.11), slice={[1:128], [0:128]}
  slice.23 = f32[1,128]{1,0} slice(Arg_0.11), slice={[0:1], [0:128]}
  ROOT concatenate.10 = f32[128,128]{1,0} concatenate(slice.22, slice.23), dimensions={0}
}

_roll_static_5.7 {
  ROOT Arg_0.13 = f32[128,128]{1,0} parameter(0)
}

_roll_static_6.8 {
  Arg_0.15 = f32[128,128]{1,0} parameter(0)
  slice.26 = f32[1,128]{1,0} slice(Arg_0.15), slice={[127:128], [0:128]}
  slice.27 = f32[127,128]{1,0} slice(Arg_0.15), slice={[0:127], [0:128]}
  ROOT concatenate.12 = f32[128,128]{1,0} concatenate(slice.26, slice.27), dimensions={0}
}

_roll_static_7.9 {
  Arg_0.17 = f32[128,128]{1,0} parameter(0)
  slice.30 = f32[2,128]{1,0} slice(Arg_0.17), slice={[126:128], [0:128]}
  slice.31 = f32[126,128]{1,0} slice(Arg_0.17), slice={[0:126], [0:128]}
  ROOT concatenate.14 = f32[128,128]{1,0} concatenate(slice.30, slice.31), dimensions={0}
}

_roll_static_8.10 {
  Arg_0.19 = f32[128,128]{1,0} parameter(0)
  slice.34 = f32[3,128]{1,0} slice(Arg_0.19), slice={[125:128], [0:128]}
  slice.35 = f32[125,128]{1,0} slice(Arg_0.19), slice={[0:125], [0:128]}
  ROOT concatenate.16 = f32[128,128]{1,0} concatenate(slice.34, slice.35), dimensions={0}
}

region_1.11 {
  reduce_sum.3 = f32[] parameter(0)
  reduce_sum.4 = f32[] parameter(1)
  ROOT reduce_sum.5 = f32[] add(reduce_sum.3, reduce_sum.4)
}

fft.12 {
  Arg_0.22 = f32[128]{0} parameter(0)
  ROOT fft.1 = c64[65]{0} fft(Arg_0.22), fft_type=RFFT, fft_length={128}
}

fft_9.13 {
  Arg_0.24 = c64[65]{0} parameter(0)
  ROOT fft.3 = f32[128]{0} fft(Arg_0.24), fft_type=IRFFT, fft_length={128}
}

solve_poisson.14 {
  Arg_0.25 = f32[128,128]{1,0} parameter(0)
  constant.45 = f32[] constant(0)
  reduce_sum.7 = f32[128]{0} reduce(Arg_0.25, constant.45), dimensions={1}, to_apply=region_1.11
  Arg_2.1 = f32[] parameter(2)
  mul.31 = f32[128]{0} broadcast(Arg_2.1), dimensions={}
  mul.32 = f32[128]{0} multiply(reduce_sum.7, mul.31)
  constant.44 = f32[] constant(1)
  sub.2 = f32[128]{0} broadcast(constant.44), dimensions={}
  sub.3 = f32[128]{0} subtract(mul.32, sub.2)
  jit_fft_.3 = c64[65]{0} call(sub.3), to_apply=fft.12
  constant.43 = c64[] constant((-0, -1))
  mul.30 = c64[65]{0} broadcast(constant.43), dimensions={}
  mul.33 = c64[65]{0} multiply(jit_fft_.3, mul.30)
  Arg_1.1 = f32[65]{0} parameter(1)
  convert_element_type.2 = c64[65]{0} convert(Arg_1.1)
  mul.34 = c64[65]{0} multiply(mul.33, convert_element_type.2)
  jit_fft_.4 = f32[128]{0} call(mul.34), to_apply=fft_9.13
  integer_pow.1 = f32[65]{0} multiply(Arg_1.1, Arg_1.1)
  convert_element_type.3 = c64[65]{0} convert(integer_pow.1)
  mul.35 = c64[65]{0} multiply(jit_fft_.3, convert_element_type.3)
  jit_fft_.5 = f32[128]{0} call(mul.35), to_apply=fft_9.13
  ROOT tuple.1 = (f32[128]{0}, f32[128]{0}, f32[128]{0}) tuple(jit_fft_.4, sub.3, jit_fft_.5)
}

_where.15 {
  Arg_0.27 = pred[128]{0} parameter(0)
  Arg_1.3 = f32[128]{0} parameter(1)
  Arg_2.3 = f32[] parameter(2)
  broadcast_in_dim.1 = f32[128]{0} broadcast(Arg_2.3), dimensions={}
  ROOT select_n.1 = f32[128]{0} select(Arg_0.27, Arg_1.3, broadcast_in_dim.1)
}

_pad.16 {
  Arg_0.29 = f32[128,128]{1,0} parameter(0)
  Arg_1.5 = s32[] parameter(1)
  convert_element_type.6 = f32[] convert(Arg_1.5)
  ROOT pad.1 = f32[128,134]{1,0} pad(Arg_0.29, convert_element_type.6), padding=0_0x3_3
}

region_0.17 {
  arg_tuple.1 = (s32[], f32[128,128]{1,0}, f32[128]{0}, f32[128]{0}) parameter(0)
  get-tuple-element.6 = f32[128]{0} get-tuple-element(arg_tuple.1), index=2
  get-tuple-element.7 = f32[128]{0} get-tuple-element(arg_tuple.1), index=3
  get-tuple-element.4 = s32[] get-tuple-element(arg_tuple.1), index=0
  constant.46 = s32[] constant(1)
  add.123 = s32[] add(get-tuple-element.4, constant.46)
  get-tuple-element.5 = f32[128,128]{1,0} get-tuple-element(arg_tuple.1), index=1
  slice.47 = f32[128,14]{1,0} slice(get-tuple-element.5), slice={[0:128], [0:14]}
  jit__roll_static_.20 = f32[128,14]{1,0} call(slice.47), to_apply=_roll_static.1
  slice.48 = f32[128,50]{1,0} slice(get-tuple-element.5), slice={[0:128], [14:64]}
  jit__roll_static_.21 = f32[128,50]{1,0} call(slice.48), to_apply=_roll_static_0.2
  slice.49 = f32[128,50]{1,0} slice(get-tuple-element.5), slice={[0:128], [64:114]}
  jit__roll_static_.22 = f32[128,50]{1,0} call(slice.49), to_apply=_roll_static_1.3
  slice.50 = f32[128,14]{1,0} slice(get-tuple-element.5), slice={[0:128], [114:128]}
  jit__roll_static_.23 = f32[128,14]{1,0} call(slice.50), to_apply=_roll_static_2.4
  concatenate.18 = f32[128,128]{1,0} concatenate(jit__roll_static_.20, jit__roll_static_.21, jit__roll_static_.22, jit__roll_static_.23), dimensions={1}
  jit__roll_static_.24 = f32[128,128]{1,0} call(concatenate.18), to_apply=_roll_static_3.5
  constant.82 = f32[1,128]{1,0} constant({...})
  mul.99 = f32[1,128]{1,0} broadcast(constant.82), dimensions={0,1}
  mul.100 = f32[128]{0} reshape(mul.99)
  mul.101 = f32[128,128]{1,0} broadcast(mul.100), dimensions={1}
  mul.102 = f32[128,128]{1,0} multiply(jit__roll_static_.24, mul.101)
  jit__roll_static_.25 = f32[128,128]{1,0} call(concatenate.18), to_apply=_roll_static_4.6
  constant.81 = f32[1,128]{1,0} constant({...})
  mul.103 = f32[1,128]{1,0} broadcast(constant.81), dimensions={0,1}
  mul.104 = f32[128]{0} reshape(mul.103)
  mul.105 = f32[128,128]{1,0} broadcast(mul.104), dimensions={1}
  mul.106 = f32[128,128]{1,0} multiply(jit__roll_static_.25, mul.105)
  add.62 = f32[128,128]{1,0} add(mul.102, mul.106)
  jit__roll_static_.26 = f32[128,128]{1,0} call(concatenate.18), to_apply=_roll_static_5.7
  constant.80 = f32[1,128]{1,0} constant({...})
  mul.107 = f32[1,128]{1,0} broadcast(constant.80), dimensions={0,1}
  mul.108 = f32[128]{0} reshape(mul.107)
  mul.109 = f32[128,128]{1,0} broadcast(mul.108), dimensions={1}
  mul.110 = f32[128,128]{1,0} multiply(jit__roll_static_.26, mul.109)
  add.63 = f32[128,128]{1,0} add(add.62, mul.110)
  jit__roll_static_.27 = f32[128,128]{1,0} call(concatenate.18), to_apply=_roll_static_6.8
  constant.79 = f32[1,128]{1,0} constant({...})
  mul.111 = f32[1,128]{1,0} broadcast(constant.79), dimensions={0,1}
  mul.112 = f32[128]{0} reshape(mul.111)
  mul.113 = f32[128,128]{1,0} broadcast(mul.112), dimensions={1}
  mul.114 = f32[128,128]{1,0} multiply(jit__roll_static_.27, mul.113)
  add.64 = f32[128,128]{1,0} add(add.63, mul.114)
  jit__roll_static_.28 = f32[128,128]{1,0} call(concatenate.18), to_apply=_roll_static_7.9
  constant.78 = f32[1,128]{1,0} constant({...})
  mul.115 = f32[1,128]{1,0} broadcast(constant.78), dimensions={0,1}
  mul.116 = f32[128]{0} reshape(mul.115)
  mul.117 = f32[128,128]{1,0} broadcast(mul.116), dimensions={1}
  mul.118 = f32[128,128]{1,0} multiply(jit__roll_static_.28, mul.117)
  add.65 = f32[128,128]{1,0} add(add.64, mul.118)
  jit__roll_static_.29 = f32[128,128]{1,0} call(concatenate.18), to_apply=_roll_static_8.10
  constant.77 = f32[1,128]{1,0} constant({...})
  mul.119 = f32[1,128]{1,0} broadcast(constant.77), dimensions={0,1}
  mul.120 = f32[128]{0} reshape(mul.119)
  mul.121 = f32[128,128]{1,0} broadcast(mul.120), dimensions={1}
  mul.122 = f32[128,128]{1,0} multiply(jit__roll_static_.29, mul.121)
  add.66 = f32[128,128]{1,0} add(add.65, mul.122)
  constant.76 = f32[65]{0} constant({...})
  constant.75 = f32[] constant(0.0787401572)
  jit_solve_poisson_.4 = (f32[128]{0}, f32[128]{0}, f32[128]{0}) call(add.66, constant.76, constant.75), to_apply=solve_poisson.14
  jit_solve_poisson_.5 = f32[128]{0} get-tuple-element(jit_solve_poisson_.4), index=0
  constant.74 = f32[] constant(0.05)
  broadcast.51 = f32[128]{0} broadcast(constant.74), dimensions={}
  mul.123 = f32[128]{0} multiply(jit_solve_poisson_.5, broadcast.51)
  constant.73 = f32[] constant(0.0787401572)
  broadcast.50 = f32[128]{0} broadcast(constant.73), dimensions={}
  div.28 = f32[128]{0} divide(mul.123, broadcast.50)
  floor.1 = f32[128]{0} floor(div.28)
  convert_element_type.7 = s32[128]{0} convert(floor.1)
  constant.60 = s32[] constant(-1)
  broadcast.37 = s32[128]{0} broadcast(constant.60), dimensions={}
  eq.42 = pred[128]{0} compare(convert_element_type.7, broadcast.37), direction=EQ
  sub.18 = f32[128]{0} subtract(div.28, floor.1)
  constant.72 = f32[] constant(20)
  broadcast.49 = f32[128]{0} broadcast(constant.72), dimensions={}
  div.29 = f32[128]{0} divide(sub.18, broadcast.49)
  mul.124 = f32[128]{0} multiply(sub.18, sub.18)
  constant.71 = f32[] constant(24)
  broadcast.48 = f32[128]{0} broadcast(constant.71), dimensions={}
  div.30 = f32[128]{0} divide(mul.124, broadcast.48)
  sub.19 = f32[128]{0} subtract(div.29, div.30)
  mul.125 = f32[128]{0} multiply(mul.124, sub.18)
  div.31 = f32[128]{0} divide(mul.125, broadcast.48)
  sub.20 = f32[128]{0} subtract(sub.19, div.31)
  mul.126 = f32[128]{0} multiply(mul.125, sub.18)
  div.32 = f32[128]{0} divide(mul.126, broadcast.48)
  add.67 = f32[128]{0} add(sub.20, div.32)
  mul.127 = f32[128]{0} multiply(mul.126, sub.18)
  constant.70 = f32[] constant(120)
  broadcast.47 = f32[128]{0} broadcast(constant.70), dimensions={}
  div.33 = f32[128]{0} divide(mul.127, broadcast.47)
  sub.21 = f32[128]{0} subtract(add.67, div.33)
  constant.59 = f32[] constant(0)
  jit__where_.42 = f32[128]{0} call(eq.42, sub.21, constant.59), to_apply=_where.15
  constant.58 = s32[] constant(-2)
  broadcast.36 = s32[128]{0} broadcast(constant.58), dimensions={}
  eq.43 = pred[128]{0} compare(convert_element_type.7, broadcast.36), direction=EQ
  constant.69 = f32[] constant(2)
  broadcast.46 = f32[128]{0} broadcast(constant.69), dimensions={}
  div.34 = f32[128]{0} divide(sub.18, broadcast.46)
  neg.2 = f32[128]{0} negate(div.34)
  mul.128 = f32[128]{0} multiply(mul.124, broadcast.46)
  constant.68 = f32[] constant(3)
  broadcast.45 = f32[128]{0} broadcast(constant.68), dimensions={}
  div.35 = f32[128]{0} divide(mul.128, broadcast.45)
  add.68 = f32[128]{0} add(neg.2, div.35)
  div.36 = f32[128]{0} divide(mul.125, broadcast.48)
  sub.22 = f32[128]{0} subtract(add.68, div.36)
  constant.67 = f32[] constant(6)
  broadcast.44 = f32[128]{0} broadcast(constant.67), dimensions={}
  div.37 = f32[128]{0} divide(mul.126, broadcast.44)
  sub.23 = f32[128]{0} subtract(sub.22, div.37)
  div.38 = f32[128]{0} divide(mul.127, broadcast.48)
  add.69 = f32[128]{0} add(sub.23, div.38)
  jit__where_.43 = f32[128]{0} call(eq.43, add.69, constant.59), to_apply=_where.15
  add.77 = f32[128]{0} add(jit__where_.42, jit__where_.43)
  constant.57 = s32[] constant(-3)
  broadcast.35 = s32[128]{0} broadcast(constant.57), dimensions={}
  eq.44 = pred[128]{0} compare(convert_element_type.7, broadcast.35), direction=EQ
  constant.66 = f32[] constant(1)
  broadcast.43 = f32[128]{0} broadcast(constant.66), dimensions={}
  div.39 = f32[128]{0} divide(sub.18, broadcast.45)
  sub.24 = f32[128]{0} subtract(broadcast.43, div.39)
  constant.65 = f32[] constant(5)
  broadcast.42 = f32[128]{0} broadcast(constant.65), dimensions={}
  mul.129 = f32[128]{0} multiply(mul.124, broadcast.42)
  constant.64 = f32[] constant(4)
  broadcast.41 = f32[128]{0} broadcast(constant.64), dimensions={}
  div.40 = f32[128]{0} divide(mul.129, broadcast.41)
  sub.25 = f32[128]{0} subtract(sub.24, div.40)
  mul.130 = f32[128]{0} multiply(mul.125, broadcast.42)
  constant.63 = f32[] constant(12)
  broadcast.40 = f32[128]{0} broadcast(constant.63), dimensions={}
  div.41 = f32[128]{0} divide(mul.130, broadcast.40)
  add.70 = f32[128]{0} add(sub.25, div.41)
  div.42 = f32[128]{0} divide(mul.126, broadcast.41)
  add.71 = f32[128]{0} add(add.70, div.42)
  div.43 = f32[128]{0} divide(mul.127, broadcast.40)
  sub.26 = f32[128]{0} subtract(add.71, div.43)
  jit__where_.44 = f32[128]{0} call(eq.44, sub.26, constant.59), to_apply=_where.15
  add.78 = f32[128]{0} add(add.77, jit__where_.44)
  constant.56 = s32[] constant(-4)
  broadcast.34 = s32[128]{0} broadcast(constant.56), dimensions={}
  eq.45 = pred[128]{0} compare(convert_element_type.7, broadcast.34), direction=EQ
  mul.131 = f32[128]{0} multiply(mul.124, broadcast.46)
  div.44 = f32[128]{0} divide(mul.131, broadcast.45)
  add.72 = f32[128]{0} add(sub.18, div.44)
  constant.62 = f32[] constant(7)
  broadcast.39 = f32[128]{0} broadcast(constant.62), dimensions={}
  mul.132 = f32[128]{0} multiply(mul.125, broadcast.39)
  div.45 = f32[128]{0} divide(mul.132, broadcast.40)
  sub.27 = f32[128]{0} subtract(add.72, div.45)
  div.46 = f32[128]{0} divide(mul.126, broadcast.44)
  sub.28 = f32[128]{0} subtract(sub.27, div.46)
  div.47 = f32[128]{0} divide(mul.127, broadcast.40)
  add.73 = f32[128]{0} add(sub.28, div.47)
  jit__where_.45 = f32[128]{0} call(eq.45, add.73, constant.59), to_apply=_where.15
  add.79 = f32[128]{0} add(add.78, jit__where_.45)
  constant.55 = s32[] constant(-5)
  broadcast.33 = s32[128]{0} broadcast(constant.55), dimensions={}
  eq.46 = pred[128]{0} compare(convert_element_type.7, broadcast.33), direction=EQ
  div.48 = f32[128]{0} divide(sub.18, broadcast.41)
  neg.3 = f32[128]{0} negate(div.48)
  div.49 = f32[128]{0} divide(mul.124, broadcast.48)
  sub.29 = f32[128]{0} subtract(neg.3, div.49)
  mul.133 = f32[128]{0} multiply(mul.125, broadcast.39)
  div.50 = f32[128]{0} divide(mul.133, broadcast.48)
  add.74 = f32[128]{0} add(sub.29, div.50)
  div.51 = f32[128]{0} divide(mul.126, broadcast.48)
  add.75 = f32[128]{0} add(add.74, div.51)
  div.52 = f32[128]{0} divide(mul.127, broadcast.48)
  sub.30 = f32[128]{0} subtract(add.75, div.52)
  jit__where_.46 = f32[128]{0} call(eq.46, sub.30, constant.59), to_apply=_where.15
  add.80 = f32[128]{0} add(add.79, jit__where_.46)
  constant.54 = s32[] constant(-6)
  broadcast.32 = s32[128]{0} broadcast(constant.54), dimensions={}
  eq.47 = pred[128]{0} compare(convert_element_type.7, broadcast.32), direction=EQ
  constant.61 = f32[] constant(30)
  broadcast.38 = f32[128]{0} broadcast(constant.61), dimensions={}
  div.53 = f32[128]{0} divide(sub.18, broadcast.38)
  div.54 = f32[128]{0} divide(mul.125, broadcast.48)
  sub.31 = f32[128]{0} subtract(div.53, div.54)
  div.55 = f32[128]{0} divide(mul.127, broadcast.47)
  add.76 = f32[128]{0} add(sub.31, div.55)
  jit__where_.47 = f32[128]{0} call(eq.47, add.76, constant.59), to_apply=_where.15
  add.81 = f32[128]{0} add(add.80, jit__where_.47)
  stack.7 = f32[128,1]{1,0} reshape(add.81)
  mul.134 = f32[128,1]{1,0} broadcast(stack.7), dimensions={0,1}
  mul.135 = f32[128]{0} reshape(mul.134)
  mul.136 = f32[128,128]{1,0} broadcast(mul.135), dimensions={0}
  constant.47 = s32[] constant(0)
  jit__pad_.1 = f32[128,134]{1,0} call(add.66, constant.47), to_apply=_pad.16
  slice.51 = f32[128,128]{1,0} slice(jit__pad_.1), slice={[0:128], [6:134]}
  mul.137 = f32[128,128]{1,0} multiply(mul.136, slice.51)
  constant.53 = s32[] constant(0)
  broadcast.31 = s32[128]{0} broadcast(constant.53), dimensions={}
  eq.48 = pred[128]{0} compare(convert_element_type.7, broadcast.31), direction=EQ
  jit__where_.48 = f32[128]{0} call(eq.48, sub.21, constant.59), to_apply=_where.15
  eq.49 = pred[128]{0} compare(convert_element_type.7, broadcast.37), direction=EQ
  jit__where_.49 = f32[128]{0} call(eq.49, add.69, constant.59), to_apply=_where.15
  add.82 = f32[128]{0} add(jit__where_.48, jit__where_.49)
  eq.50 = pred[128]{0} compare(convert_element_type.7, broadcast.36), direction=EQ
  jit__where_.50 = f32[128]{0} call(eq.50, sub.26, constant.59), to_apply=_where.15
  add.83 = f32[128]{0} add(add.82, jit__where_.50)
  eq.51 = pred[128]{0} compare(convert_element_type.7, broadcast.35), direction=EQ
  jit__where_.51 = f32[128]{0} call(eq.51, add.73, constant.59), to_apply=_where.15
  add.84 = f32[128]{0} add(add.83, jit__where_.51)
  eq.52 = pred[128]{0} compare(convert_element_type.7, broadcast.34), direction=EQ
  jit__where_.52 = f32[128]{0} call(eq.52, sub.30, constant.59), to_apply=_where.15
  add.85 = f32[128]{0} add(add.84, jit__where_.52)
  eq.53 = pred[128]{0} compare(convert_element_type.7, broadcast.33), direction=EQ
  jit__where_.53 = f32[128]{0} call(eq.53, add.76, constant.59), to_apply=_where.15
  add.86 = f32[128]{0} add(add.85, jit__where_.53)
  stack.8 = f32[128,1]{1,0} reshape(add.86)
  mul.138 = f32[128,1]{1,0} broadcast(stack.8), dimensions={0,1}
  mul.139 = f32[128]{0} reshape(mul.138)
  mul.140 = f32[128,128]{1,0} broadcast(mul.139), dimensions={0}
  slice.52 = f32[128,128]{1,0} slice(jit__pad_.1), slice={[0:128], [5:133]}
  mul.141 = f32[128,128]{1,0} multiply(mul.140, slice.52)
  add.112 = f32[128,128]{1,0} add(mul.137, mul.141)
  constant.52 = s32[] constant(1)
  broadcast.30 = s32[128]{0} broadcast(constant.52), dimensions={}
  eq.54 = pred[128]{0} compare(convert_element_type.7, broadcast.30), direction=EQ
  jit__where_.54 = f32[128]{0} call(eq.54, sub.21, constant.59), to_apply=_where.15
  eq.55 = pred[128]{0} compare(convert_element_type.7, broadcast.31), direction=EQ
  jit__where_.55 = f32[128]{0} call(eq.55, add.69, constant.59), to_apply=_where.15
  add.87 = f32[128]{0} add(jit__where_.54, jit__where_.55)
  eq.56 = pred[128]{0} compare(convert_element_type.7, broadcast.37), direction=EQ
  jit__where_.56 = f32[128]{0} call(eq.56, sub.26, constant.59), to_apply=_where.15
  add.88 = f32[128]{0} add(add.87, jit__where_.56)
  eq.57 = pred[128]{0} compare(convert_element_type.7, broadcast.36), direction=EQ
  jit__where_.57 = f32[128]{0} call(eq.57, add.73, constant.59), to_apply=_where.15
  add.89 = f32[128]{0} add(add.88, jit__where_.57)
  eq.58 = pred[128]{0} compare(convert_element_type.7, broadcast.35), direction=EQ
  jit__where_.58 = f32[128]{0} call(eq.58, sub.30, constant.59), to_apply=_where.15
  add.90 = f32[128]{0} add(add.89, jit__where_.58)
  eq.59 = pred[128]{0} compare(convert_element_type.7, broadcast.34), direction=EQ
  jit__where_.59 = f32[128]{0} call(eq.59, add.76, constant.59), to_apply=_where.15
  add.91 = f32[128]{0} add(add.90, jit__where_.59)
  stack.9 = f32[128,1]{1,0} reshape(add.91)
  mul.142 = f32[128,1]{1,0} broadcast(stack.9), dimensions={0,1}
  mul.143 = f32[128]{0} reshape(mul.142)
  mul.144 = f32[128,128]{1,0} broadcast(mul.143), dimensions={0}
  slice.53 = f32[128,128]{1,0} slice(jit__pad_.1), slice={[0:128], [4:132]}
  mul.145 = f32[128,128]{1,0} multiply(mul.144, slice.53)
  add.113 = f32[128,128]{1,0} add(add.112, mul.145)
  constant.51 = s32[] constant(2)
  broadcast.29 = s32[128]{0} broadcast(constant.51), dimensions={}
  eq.60 = pred[128]{0} compare(convert_element_type.7, broadcast.29), direction=EQ
  jit__where_.60 = f32[128]{0} call(eq.60, sub.21, constant.59), to_apply=_where.15
  eq.61 = pred[128]{0} compare(convert_element_type.7, broadcast.30), direction=EQ
  jit__where_.61 = f32[128]{0} call(eq.61, add.69, constant.59), to_apply=_where.15
  add.92 = f32[128]{0} add(jit__where_.60, jit__where_.61)
  eq.62 = pred[128]{0} compare(convert_element_type.7, broadcast.31), direction=EQ
  jit__where_.62 = f32[128]{0} call(eq.62, sub.26, constant.59), to_apply=_where.15
  add.93 = f32[128]{0} add(add.92, jit__where_.62)
  eq.63 = pred[128]{0} compare(convert_element_type.7, broadcast.37), direction=EQ
  jit__where_.63 = f32[128]{0} call(eq.63, add.73, constant.59), to_apply=_where.15
  add.94 = f32[128]{0} add(add.93, jit__where_.63)
  eq.64 = pred[128]{0} compare(convert_element_type.7, broadcast.36), direction=EQ
  jit__where_.64 = f32[128]{0} call(eq.64, sub.30, constant.59), to_apply=_where.15
  add.95 = f32[128]{0} add(add.94, jit__where_.64)
  eq.65 = pred[128]{0} compare(convert_element_type.7, broadcast.35), direction=EQ
  jit__where_.65 = f32[128]{0} call(eq.65, add.76, constant.59), to_apply=_where.15
  add.96 = f32[128]{0} add(add.95, jit__where_.65)
  stack.10 = f32[128,1]{1,0} reshape(add.96)
  mul.146 = f32[128,1]{1,0} broadcast(stack.10), dimensions={0,1}
  mul.147 = f32[128]{0} reshape(mul.146)
  mul.148 = f32[128,128]{1,0} broadcast(mul.147), dimensions={0}
  slice.54 = f32[128,128]{1,0} slice(jit__pad_.1), slice={[0:128], [3:131]}
  mul.149 = f32[128,128]{1,0} multiply(mul.148, slice.54)
  add.114 = f32[128,128]{1,0} add(add.113, mul.149)
  constant.50 = s32[] constant(3)
  broadcast.28 = s32[128]{0} broadcast(constant.50), dimensions={}
  eq.66 = pred[128]{0} compare(convert_element_type.7, broadcast.28), direction=EQ
  jit__where_.66 = f32[128]{0} call(eq.66, sub.21, constant.59), to_apply=_where.15
  eq.67 = pred[128]{0} compare(convert_element_type.7, broadcast.29), direction=EQ
  jit__where_.67 = f32[128]{0} call(eq.67, add.69, constant.59), to_apply=_where.15
  add.97 = f32[128]{0} add(jit__where_.66, jit__where_.67)
  eq.68 = pred[128]{0} compare(convert_element_type.7, broadcast.30), direction=EQ
  jit__where_.68 = f32[128]{0} call(eq.68, sub.26, constant.59), to_apply=_where.15
  add.98 = f32[128]{0} add(add.97, jit__where_.68)
  eq.69 = pred[128]{0} compare(convert_element_type.7, broadcast.31), direction=EQ
  jit__where_.69 = f32[128]{0} call(eq.69, add.73, constant.59), to_apply=_where.15
  add.99 = f32[128]{0} add(add.98, jit__where_.69)
  eq.70 = pred[128]{0} compare(convert_element_type.7, broadcast.37), direction=EQ
  jit__where_.70 = f32[128]{0} call(eq.70, sub.30, constant.59), to_apply=_where.15
  add.100 = f32[128]{0} add(add.99, jit__where_.70)
  eq.71 = pred[128]{0} compare(convert_element_type.7, broadcast.36), direction=EQ
  jit__where_.71 = f32[128]{0} call(eq.71, add.76, constant.59), to_apply=_where.15
  add.101 = f32[128]{0} add(add.100, jit__where_.71)
  stack.11 = f32[128,1]{1,0} reshape(add.101)
  mul.150 = f32[128,1]{1,0} broadcast(stack.11), dimensions={0,1}
  mul.151 = f32[128]{0} reshape(mul.150)
  mul.152 = f32[128,128]{1,0} broadcast(mul.151), dimensions={0}
  slice.55 = f32[128,128]{1,0} slice(jit__pad_.1), slice={[0:128], [2:130]}
  mul.153 = f32[128,128]{1,0} multiply(mul.152, slice.55)
  add.115 = f32[128,128]{1,0} add(add.114, mul.153)
  constant.49 = s32[] constant(4)
  broadcast.27 = s32[128]{0} broadcast(constant.49), dimensions={}
  eq.72 = pred[128]{0} compare(convert_element_type.7, broadcast.27), direction=EQ
  jit__where_.72 = f32[128]{0} call(eq.72, sub.21, constant.59), to_apply=_where.15
  eq.73 = pred[128]{0} compare(convert_element_type.7, broadcast.28), direction=EQ
  jit__where_.73 = f32[128]{0} call(eq.73, add.69, constant.59), to_apply=_where.15
  add.102 = f32[128]{0} add(jit__where_.72, jit__where_.73)
  eq.74 = pred[128]{0} compare(convert_element_type.7, broadcast.29), direction=EQ
  jit__where_.74 = f32[128]{0} call(eq.74, sub.26, constant.59), to_apply=_where.15
  add.103 = f32[128]{0} add(add.102, jit__where_.74)
  eq.75 = pred[128]{0} compare(convert_element_type.7, broadcast.30), direction=EQ
  jit__where_.75 = f32[128]{0} call(eq.75, add.73, constant.59), to_apply=_where.15
  add.104 = f32[128]{0} add(add.103, jit__where_.75)
  eq.76 = pred[128]{0} compare(convert_element_type.7, broadcast.31), direction=EQ
  jit__where_.76 = f32[128]{0} call(eq.76, sub.30, constant.59), to_apply=_where.15
  add.105 = f32[128]{0} add(add.104, jit__where_.76)
  eq.77 = pred[128]{0} compare(convert_element_type.7, broadcast.37), direction=EQ
  jit__where_.77 = f32[128]{0} call(eq.77, add.76, constant.59), to_apply=_where.15
  add.106 = f32[128]{0} add(add.105, jit__where_.77)
  stack.12 = f32[128,1]{1,0} reshape(add.106)
  mul.154 = f32[128,1]{1,0} broadcast(stack.12), dimensions={0,1}
  mul.155 = f32[128]{0} reshape(mul.154)
  mul.156 = f32[128,128]{1,0} broadcast(mul.155), dimensions={0}
  slice.56 = f32[128,128]{1,0} slice(jit__pad_.1), slice={[0:128], [1:129]}
  mul.157 = f32[128,128]{1,0} multiply(mul.156, slice.56)
  add.116 = f32[128,128]{1,0} add(add.115, mul.157)
  constant.48 = s32[] constant(5)
  broadcast.26 = s32[128]{0} broadcast(constant.48), dimensions={}
  eq.78 = pred[128]{0} compare(convert_element_type.7, broadcast.26), direction=EQ
  jit__where_.78 = f32[128]{0} call(eq.78, sub.21, constant.59), to_apply=_where.15
  eq.79 = pred[128]{0} compare(convert_element_type.7, broadcast.27), direction=EQ
  jit__where_.79 = f32[128]{0} call(eq.79, add.69, constant.59), to_apply=_where.15
  add.107 = f32[128]{0} add(jit__where_.78, jit__where_.79)
  eq.80 = pred[128]{0} compare(convert_element_type.7, broadcast.28), direction=EQ
  jit__where_.80 = f32[128]{0} call(eq.80, sub.26, constant.59), to_apply=_where.15
  add.108 = f32[128]{0} add(add.107, jit__where_.80)
  eq.81 = pred[128]{0} compare(convert_element_type.7, broadcast.29), direction=EQ
  jit__where_.81 = f32[128]{0} call(eq.81, add.73, constant.59), to_apply=_where.15
  add.109 = f32[128]{0} add(add.108, jit__where_.81)
  eq.82 = pred[128]{0} compare(convert_element_type.7, broadcast.30), direction=EQ
  jit__where_.82 = f32[128]{0} call(eq.82, sub.30, constant.59), to_apply=_where.15
  add.110 = f32[128]{0} add(add.109, jit__where_.82)
  eq.83 = pred[128]{0} compare(convert_element_type.7, broadcast.31), direction=EQ
  jit__where_.83 = f32[128]{0} call(eq.83, add.76, constant.59), to_apply=_where.15
  add.111 = f32[128]{0} add(add.110, jit__where_.83)
  stack.13 = f32[128,1]{1,0} reshape(add.111)
  mul.158 = f32[128,1]{1,0} broadcast(stack.13), dimensions={0,1}
  mul.159 = f32[128]{0} reshape(mul.158)
  mul.160 = f32[128,128]{1,0} broadcast(mul.159), dimensions={0}
  slice.57 = f32[128,128]{1,0} slice(jit__pad_.1), slice={[0:128], [0:128]}
  mul.161 = f32[128,128]{1,0} multiply(mul.160, slice.57)
  add.117 = f32[128,128]{1,0} add(add.116, mul.161)
  slice.58 = f32[128,14]{1,0} slice(add.117), slice={[0:128], [0:14]}
  jit__roll_static_.30 = f32[128,14]{1,0} call(slice.58), to_apply=_roll_static.1
  slice.59 = f32[128,50]{1,0} slice(add.117), slice={[0:128], [14:64]}
  jit__roll_static_.31 = f32[128,50]{1,0} call(slice.59), to_apply=_roll_static_0.2
  slice.60 = f32[128,50]{1,0} slice(add.117), slice={[0:128], [64:114]}
  jit__roll_static_.32 = f32[128,50]{1,0} call(slice.60), to_apply=_roll_static_1.3
  slice.61 = f32[128,14]{1,0} slice(add.117), slice={[0:128], [114:128]}
  jit__roll_static_.33 = f32[128,14]{1,0} call(slice.61), to_apply=_roll_static_2.4
  concatenate.19 = f32[128,128]{1,0} concatenate(jit__roll_static_.30, jit__roll_static_.31, jit__roll_static_.32, jit__roll_static_.33), dimensions={1}
  jit__roll_static_.34 = f32[128,128]{1,0} call(concatenate.19), to_apply=_roll_static_3.5
  mul.162 = f32[1,128]{1,0} broadcast(constant.82), dimensions={0,1}
  mul.163 = f32[128]{0} reshape(mul.162)
  mul.164 = f32[128,128]{1,0} broadcast(mul.163), dimensions={1}
  mul.165 = f32[128,128]{1,0} multiply(jit__roll_static_.34, mul.164)
  jit__roll_static_.35 = f32[128,128]{1,0} call(concatenate.19), to_apply=_roll_static_4.6
  mul.166 = f32[1,128]{1,0} broadcast(constant.81), dimensions={0,1}
  mul.167 = f32[128]{0} reshape(mul.166)
  mul.168 = f32[128,128]{1,0} broadcast(mul.167), dimensions={1}
  mul.169 = f32[128,128]{1,0} multiply(jit__roll_static_.35, mul.168)
  add.118 = f32[128,128]{1,0} add(mul.165, mul.169)
  jit__roll_static_.36 = f32[128,128]{1,0} call(concatenate.19), to_apply=_roll_static_5.7
  mul.170 = f32[1,128]{1,0} broadcast(constant.80), dimensions={0,1}
  mul.171 = f32[128]{0} reshape(mul.170)
  mul.172 = f32[128,128]{1,0} broadcast(mul.171), dimensions={1}
  mul.173 = f32[128,128]{1,0} multiply(jit__roll_static_.36, mul.172)
  add.119 = f32[128,128]{1,0} add(add.118, mul.173)
  jit__roll_static_.37 = f32[128,128]{1,0} call(concatenate.19), to_apply=_roll_static_6.8
  mul.174 = f32[1,128]{1,0} broadcast(constant.79), dimensions={0,1}
  mul.175 = f32[128]{0} reshape(mul.174)
  mul.176 = f32[128,128]{1,0} broadcast(mul.175), dimensions={1}
  mul.177 = f32[128,128]{1,0} multiply(jit__roll_static_.37, mul.176)
  add.120 = f32[128,128]{1,0} add(add.119, mul.177)
  jit__roll_static_.38 = f32[128,128]{1,0} call(concatenate.19), to_apply=_roll_static_7.9
  mul.178 = f32[1,128]{1,0} broadcast(constant.78), dimensions={0,1}
  mul.179 = f32[128]{0} reshape(mul.178)
  mul.180 = f32[128,128]{1,0} broadcast(mul.179), dimensions={1}
  mul.181 = f32[128,128]{1,0} multiply(jit__roll_static_.38, mul.180)
  add.121 = f32[128,128]{1,0} add(add.120, mul.181)
  jit__roll_static_.39 = f32[128,128]{1,0} call(concatenate.19), to_apply=_roll_static_8.10
  mul.182 = f32[1,128]{1,0} broadcast(constant.77), dimensions={0,1}
  mul.183 = f32[128]{0} reshape(mul.182)
  mul.184 = f32[128,128]{1,0} broadcast(mul.183), dimensions={1}
  mul.185 = f32[128,128]{1,0} multiply(jit__roll_static_.39, mul.184)
  add.122 = f32[128,128]{1,0} add(add.121, mul.185)
  jit_solve_poisson_.6 = f32[128]{0} get-tuple-element(jit_solve_poisson_.4), index=1
  jit_solve_poisson_.7 = f32[128]{0} get-tuple-element(jit_solve_poisson_.4), index=2
  ROOT tuple.3 = (s32[], f32[128,128]{1,0}, f32[128]{0}, f32[128]{0}) tuple(add.123, add.122, jit_solve_poisson_.6, jit_solve_poisson_.7)
}

region_2.18 {
  arg_tuple.3 = (s32[], f32[128,128]{1,0}, f32[128]{0}, f32[128]{0}) parameter(0)
  get-tuple-element.13 = f32[128,128]{1,0} get-tuple-element(arg_tuple.3), index=1
  get-tuple-element.14 = f32[128]{0} get-tuple-element(arg_tuple.3), index=2
  get-tuple-element.15 = f32[128]{0} get-tuple-element(arg_tuple.3), index=3
  get-tuple-element.12 = s32[] get-tuple-element(arg_tuple.3), index=0
  constant.84 = s32[] constant(3)
  ROOT lt.1 = pred[] compare(get-tuple-element.12, constant.84), direction=LT
}

ENTRY main.19 {
  constant.87 = s32[] constant(0)
  start_state_2__0_.1 = f32[128,128]{1,0} parameter(6)
  start_state_1__0_.1 = f32[128]{0} parameter(4)
  start_state_1__1_.1 = f32[128]{0} parameter(5)
  while.6 = (s32[], f32[128,128]{1,0}, f32[128]{0}, f32[128]{0}) tuple(constant.87, start_state_2__0_.1, start_state_1__0_.1, start_state_1__1_.1)
  while.7 = (s32[], f32[128,128]{1,0}, f32[128]{0}, f32[128]{0}) while(while.6), condition=region_2.18, body=region_0.17
  while.8 = s32[] get-tuple-element(while.7), index=0
  start_state_0__0_.1 = f32[128]{0} parameter(0)
  start_state_0__1_.1 = f32[128]{0} parameter(1)
  start_state_0__2_.1 = f32[65]{0} parameter(2)
  start_state_0__3_.1 = s32[6]{0} parameter(3)
  while.10 = f32[128]{0} get-tuple-element(while.7), index=2
  while.11 = f32[128]{0} get-tuple-element(while.7), index=3
  while.9 = f32[128,128]{1,0} get-tuple-element(while.7), index=1
  start_state_2__1_.1 = f32[128]{0} parameter(7)
  start_state_3_.1 = f32[] parameter(8)
  constant.85 = f32[] constant(0.15)
  add.126 = f32[] add(start_state_3_.1, constant.85)
  start_state_4_.1 = s32[] parameter(9)
  constant.86 = s32[] constant(3)
  add.127 = s32[] add(start_state_4_.1, constant.86)
  ROOT tuple.5 = (f32[128]{0}, f32[128]{0}, f32[65]{0}, s32[6]{0}, f32[128]{0}, /*index=5*/f32[128]{0}, f32[128,128]{1,0}, f32[128]{0}, f32[], s32[]) tuple(start_state_0__0_.1, start_state_0__1_.1, start_state_0__2_.1, start_state_0__3_.1, while.10, while.11, while.9, start_state_2__1_.1, add.126, add.127)
}

