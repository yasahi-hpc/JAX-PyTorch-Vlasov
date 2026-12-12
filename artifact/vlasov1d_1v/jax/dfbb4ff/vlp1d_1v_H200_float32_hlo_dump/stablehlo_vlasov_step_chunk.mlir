module @jit_run_chunk attributes {mhlo.num_partitions = 1 : i32, mhlo.num_replicas = 1 : i32} {
  func.func public @main(%arg0: tensor<128xf32>, %arg1: tensor<128xf32>, %arg2: tensor<65xf32>, %arg3: tensor<6xi32>, %arg4: tensor<128xf32>, %arg5: tensor<128xf32>, %arg6: tensor<128x128xf32>, %arg7: tensor<128xf32>, %arg8: tensor<f32>, %arg9: tensor<i32>) -> (tensor<128xf32> {jax.result_info = "result[0][0]"}, tensor<128xf32> {jax.result_info = "result[0][1]"}, tensor<65xf32> {jax.result_info = "result[0][2]"}, tensor<6xi32> {jax.result_info = "result[0][3]"}, tensor<128xf32> {jax.result_info = "result[1][0]"}, tensor<128xf32> {jax.result_info = "result[1][1]"}, tensor<128x128xf32> {jax.result_info = "result[2][0]"}, tensor<128xf32> {jax.result_info = "result[2][1]"}, tensor<f32> {jax.result_info = "result[3]"}, tensor<i32> {jax.result_info = "result[4]"}) {
    %cst = stablehlo.constant dense<"0x0000A0C0F67A9DC0ECF59AC0E27098C0D8EB95C0CE6693C0C4E190C0BA5C8EC0B0D78BC0A65289C09BCD86C0914884C086C381C0F97C7EC0E57279C0D16874C0BD5E6FC0A9546AC0944A65C0804060C06C365BC0582C56C0442251C030184CC01C0E47C0080442C0F4F93CC0E0EF37C0CCE532C0B8DB2DC0A4D128C090C723C07CBD1EC068B319C054A914C0409F0FC02B950AC0178B05C0038100C0DEEDF6BFB6D9ECBF8EC5E2BF65B1D8BF3D9DCEBF1189C4BFE974BABFC160B0BF994CA6BF70389CBF482492BF201088BFF0F77BBFA0CF67BF4CA753BFFC7E3FBFAC562BBF5C2E17BF0C0603BF70BBDDBED06AB5BE301A8DBE209349BEC0E3F1BD804221BD8042213DC0E3F13D2093493E301A8D3ED06AB53E70BBDD3E0806033F5C2E173FAC562B3F007F3F3F50A7533FA0CF673FF0F77B3F2010883F4824923F70389C3F984CA63FC060B03FE874BA3F1089C43F3A9DCE3F62B1D83F8AC5E23FB2D9EC3FDDEDF63F02810040168B05402A950A403E9F0F4052A9144066B319407ABD1E4090C72340A4D12840B8DB2D40CCE53240E0EF3740F4F93C40080442401C0E474030184C4045225140592C56406D365B4081406040954A6540A9546A40BD5E6F40D1687440E5727940F97C7E4086C38140914884409BCD8640A5528940AFD78B40BA5C8E40C4E19040CE669340D8EB9540E2709840ECF59A40F67A9D400000A040"> : tensor<128xf32>
    %c = stablehlo.constant dense<[-2, -1, 0, 1, 2, 3]> : tensor<6xi32>
    %cst_0 = stablehlo.constant dense<[0.000000e+00, 2.000000e+00, 1.000000e+00, 0.666666746, 5.000000e-01, 4.000000e-01, 0.333333373, 0.285714298, 2.500000e-01, 0.222222224, 2.000000e-01, 0.181818187, 0.166666687, 0.153846174, 0.142857149, 0.13333334, 1.250000e-01, 0.117647059, 0.111111112, 0.105263159, 1.000000e-01, 0.095238097, 0.0909090936, 0.0869565233, 0.0833333432, 8.000000e-02, 0.0769230872, 0.0740740672, 0.0714285746, 0.068965517, 0.0666666701, 0.0645161271, 6.250000e-02, 0.0606060587, 0.0588235296, 0.0571428575, 0.055555556, 0.0540540516, 0.0526315793, 0.051282052, 5.000000e-02, 0.048780486, 0.0476190485, 0.0465116277, 0.0454545468, 0.0444444455, 0.0434782617, 0.0425531901, 0.0416666716, 0.0408163257, 4.000000e-02, 0.0392156914, 0.0384615436, 0.0377358496, 0.0370370336, 0.0363636352, 0.0357142873, 0.0350877196, 0.0344827585, 0.0338983051, 0.0333333351, 0.0327868871, 0.0322580636, 0.0317460336, 3.125000e-02]> : tensor<65xf32>
    %c_1 = stablehlo.constant dense<0> : tensor<i32>
    %0:7 = stablehlo.while(%iterArg = %cst, %iterArg_4 = %c, %iterArg_5 = %cst_0, %iterArg_6 = %c_1, %iterArg_7 = %arg6, %iterArg_8 = %arg4, %iterArg_9 = %arg5) : tensor<128xf32>, tensor<6xi32>, tensor<65xf32>, tensor<i32>, tensor<128x128xf32>, tensor<128xf32>, tensor<128xf32>
    cond {
      %c_10 = stablehlo.constant dense<1000> : tensor<i32>
      %3 = stablehlo.compare  LT, %iterArg_6, %c_10,  SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
      stablehlo.return %3 : tensor<i1>
    } do {
      %3:3 = func.call @closed_call(%iterArg, %iterArg_4, %iterArg_5, %iterArg_7, %iterArg_8, %iterArg_9) : (tensor<128xf32>, tensor<6xi32>, tensor<65xf32>, tensor<128x128xf32>, tensor<128xf32>, tensor<128xf32>) -> (tensor<128x128xf32>, tensor<128xf32>, tensor<128xf32>)
      %c_10 = stablehlo.constant dense<1> : tensor<i32>
      %4 = stablehlo.add %iterArg_6, %c_10 : tensor<i32>
      stablehlo.return %iterArg, %iterArg_4, %iterArg_5, %4, %3#0, %3#1, %3#2 : tensor<128xf32>, tensor<6xi32>, tensor<65xf32>, tensor<i32>, tensor<128x128xf32>, tensor<128xf32>, tensor<128xf32>
    }
    %cst_2 = stablehlo.constant dense<5.000000e+01> : tensor<f32>
    %1 = stablehlo.add %arg8, %cst_2 : tensor<f32>
    %c_3 = stablehlo.constant dense<1000> : tensor<i32>
    %2 = stablehlo.add %arg9, %c_3 : tensor<i32>
    return %arg0, %arg1, %arg2, %arg3, %0#5, %0#6, %0#4, %arg7, %1, %2 : tensor<128xf32>, tensor<128xf32>, tensor<65xf32>, tensor<6xi32>, tensor<128xf32>, tensor<128xf32>, tensor<128x128xf32>, tensor<128xf32>, tensor<f32>, tensor<i32>
  }
  func.func private @closed_call(%arg0: tensor<128xf32>, %arg1: tensor<6xi32>, %arg2: tensor<65xf32>, %arg3: tensor<128x128xf32>, %arg4: tensor<128xf32>, %arg5: tensor<128xf32>) -> (tensor<128x128xf32>, tensor<128xf32>, tensor<128xf32>) {
    %0 = stablehlo.transpose %arg3, dims = [1, 0] : (tensor<128x128xf32>) -> tensor<128x128xf32>
    %cst = stablehlo.constant dense<2.500000e-02> : tensor<f32>
    %cst_0 = stablehlo.constant dense<0.0981747731> : tensor<f32>
    %1 = call @advect_1d_vectorized(%0, %arg0, %cst, %cst_0, %arg1) : (tensor<128x128xf32>, tensor<128xf32>, tensor<f32>, tensor<f32>, tensor<6xi32>) -> tensor<128x128xf32>
    %2 = stablehlo.transpose %1, dims = [1, 0] : (tensor<128x128xf32>) -> tensor<128x128xf32>
    %cst_1 = stablehlo.constant dense<0.0787401571> : tensor<f32>
    %3:3 = call @solve_poisson(%2, %arg2, %cst_1) : (tensor<128x128xf32>, tensor<65xf32>, tensor<f32>) -> (tensor<128xf32>, tensor<128xf32>, tensor<128xf32>)
    %cst_2 = stablehlo.constant dense<5.000000e-02> : tensor<f32>
    %cst_3 = stablehlo.constant dense<0.0787401571> : tensor<f32>
    %4 = call @advect_1d_vectorized_40(%2, %3#0, %cst_2, %cst_3, %arg1) : (tensor<128x128xf32>, tensor<128xf32>, tensor<f32>, tensor<f32>, tensor<6xi32>) -> tensor<128x128xf32>
    %5 = stablehlo.transpose %4, dims = [1, 0] : (tensor<128x128xf32>) -> tensor<128x128xf32>
    %cst_4 = stablehlo.constant dense<2.500000e-02> : tensor<f32>
    %cst_5 = stablehlo.constant dense<0.0981747731> : tensor<f32>
    %6 = call @advect_1d_vectorized(%5, %arg0, %cst_4, %cst_5, %arg1) : (tensor<128x128xf32>, tensor<128xf32>, tensor<f32>, tensor<f32>, tensor<6xi32>) -> tensor<128x128xf32>
    %7 = stablehlo.transpose %6, dims = [1, 0] : (tensor<128x128xf32>) -> tensor<128x128xf32>
    return %7, %3#1, %3#2 : tensor<128x128xf32>, tensor<128xf32>, tensor<128xf32>
  }
  func.func private @advect_1d_vectorized(%arg0: tensor<128x128xf32>, %arg1: tensor<128xf32>, %arg2: tensor<f32>, %arg3: tensor<f32>, %arg4: tensor<6xi32>) -> tensor<128x128xf32> {
    %0 = stablehlo.iota dim = 0 : tensor<128xi32>
    %1 = stablehlo.broadcast_in_dim %arg1, dims = [0] : (tensor<128xf32>) -> tensor<128x1xf32>
    %2 = stablehlo.convert %arg2 : tensor<f32>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %4 = stablehlo.multiply %1, %3 : tensor<128x1xf32>
    %5 = stablehlo.convert %arg3 : tensor<f32>
    %6 = stablehlo.broadcast_in_dim %5, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %7 = stablehlo.divide %4, %6 : tensor<128x1xf32>
    %8 = stablehlo.floor %7 : tensor<128x1xf32>
    %9 = stablehlo.subtract %7, %8 : tensor<128x1xf32>
    %cst = stablehlo.constant dense<1.000000e+00> : tensor<f32>
    %10 = stablehlo.broadcast_in_dim %cst, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %11 = stablehlo.subtract %10, %9 : tensor<128x1xf32>
    %12 = stablehlo.broadcast_in_dim %0, dims = [1] : (tensor<128xi32>) -> tensor<1x128xi32>
    %13 = stablehlo.convert %8 : (tensor<128x1xf32>) -> tensor<128x1xi32>
    %14 = stablehlo.broadcast_in_dim %12, dims = [0, 1] : (tensor<1x128xi32>) -> tensor<128x128xi32>
    %15 = stablehlo.broadcast_in_dim %13, dims = [0, 1] : (tensor<128x1xi32>) -> tensor<128x128xi32>
    %16 = stablehlo.subtract %14, %15 : tensor<128x128xi32>
    %c = stablehlo.constant dense<1> : tensor<i32>
    %17 = stablehlo.broadcast_in_dim %c, dims = [] : (tensor<i32>) -> tensor<128x128xi32>
    %18 = stablehlo.subtract %16, %17 : tensor<128x128xi32>
    %19 = stablehlo.broadcast_in_dim %18, dims = [0, 1] : (tensor<128x128xi32>) -> tensor<128x128x1xi32>
    %20 = stablehlo.broadcast_in_dim %arg4, dims = [2] : (tensor<6xi32>) -> tensor<1x1x6xi32>
    %21 = stablehlo.broadcast_in_dim %19, dims = [0, 1, 2] : (tensor<128x128x1xi32>) -> tensor<128x128x6xi32>
    %22 = stablehlo.broadcast_in_dim %20, dims = [0, 1, 2] : (tensor<1x1x6xi32>) -> tensor<128x128x6xi32>
    %23 = stablehlo.add %21, %22 : tensor<128x128x6xi32>
    %c_0 = stablehlo.constant dense<128> : tensor<i32>
    %24 = call @remainder(%23, %c_0) : (tensor<128x128x6xi32>, tensor<i32>) -> tensor<128x128x6xi32>
    %25 = stablehlo.iota dim = 0 : tensor<128xi32>
    %26 = stablehlo.broadcast_in_dim %25, dims = [0] : (tensor<128xi32>) -> tensor<128x1x1xi32>
    %c_1 = stablehlo.constant dense<128> : tensor<i32>
    %27 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i32>) -> tensor<128x1x1xi32>
    %28 = stablehlo.multiply %26, %27 : tensor<128x1x1xi32>
    %29 = stablehlo.broadcast_in_dim %28, dims = [0, 1, 2] : (tensor<128x1x1xi32>) -> tensor<128x128x6xi32>
    %30 = stablehlo.add %29, %24 : tensor<128x128x6xi32>
    %31 = stablehlo.reshape %arg0 : (tensor<128x128xf32>) -> tensor<16384xf32>
    %32 = stablehlo.reshape %30 : (tensor<128x128x6xi32>) -> tensor<98304xi32>
    %c_2 = stablehlo.constant dense<0> : tensor<i32>
    %33 = stablehlo.broadcast_in_dim %c_2, dims = [] : (tensor<i32>) -> tensor<98304xi32>
    %34 = stablehlo.compare  LT, %32, %33,  SIGNED : (tensor<98304xi32>, tensor<98304xi32>) -> tensor<98304xi1>
    %c_3 = stablehlo.constant dense<16384> : tensor<i32>
    %35 = stablehlo.broadcast_in_dim %c_3, dims = [] : (tensor<i32>) -> tensor<98304xi32>
    %36 = stablehlo.add %32, %35 : tensor<98304xi32>
    %37 = stablehlo.select %34, %36, %32 : tensor<98304xi1>, tensor<98304xi32>
    %38 = stablehlo.broadcast_in_dim %37, dims = [0] : (tensor<98304xi32>) -> tensor<98304x1xi32>
    %39 = "stablehlo.gather"(%31, %38) <{dimension_numbers = #stablehlo.gather<collapsed_slice_dims = [0], start_index_map = [0], index_vector_dim = 1>, indices_are_sorted = false, slice_sizes = array<i64: 1>}> : (tensor<16384xf32>, tensor<98304x1xi32>) -> tensor<98304xf32>
    %40 = stablehlo.reshape %39 : (tensor<98304xf32>) -> tensor<128x128x6xf32>
    %41 = stablehlo.multiply %11, %11 : tensor<128x1xf32>
    %42 = stablehlo.multiply %41, %11 : tensor<128x1xf32>
    %43 = stablehlo.multiply %42, %11 : tensor<128x1xf32>
    %44 = stablehlo.multiply %43, %11 : tensor<128x1xf32>
    %cst_4 = stablehlo.constant dense<2.000000e+01> : tensor<f32>
    %45 = stablehlo.broadcast_in_dim %cst_4, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %46 = stablehlo.divide %11, %45 : tensor<128x1xf32>
    %cst_5 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %47 = stablehlo.broadcast_in_dim %cst_5, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %48 = stablehlo.divide %41, %47 : tensor<128x1xf32>
    %49 = stablehlo.subtract %46, %48 : tensor<128x1xf32>
    %cst_6 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %50 = stablehlo.broadcast_in_dim %cst_6, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %51 = stablehlo.divide %42, %50 : tensor<128x1xf32>
    %52 = stablehlo.subtract %49, %51 : tensor<128x1xf32>
    %cst_7 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %53 = stablehlo.broadcast_in_dim %cst_7, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %54 = stablehlo.divide %43, %53 : tensor<128x1xf32>
    %55 = stablehlo.add %52, %54 : tensor<128x1xf32>
    %cst_8 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
    %56 = stablehlo.broadcast_in_dim %cst_8, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %57 = stablehlo.divide %44, %56 : tensor<128x1xf32>
    %58 = stablehlo.subtract %55, %57 : tensor<128x1xf32>
    %cst_9 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %59 = stablehlo.broadcast_in_dim %cst_9, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %60 = stablehlo.divide %11, %59 : tensor<128x1xf32>
    %61 = stablehlo.negate %60 : tensor<128x1xf32>
    %cst_10 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %62 = stablehlo.broadcast_in_dim %cst_10, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %63 = stablehlo.multiply %62, %41 : tensor<128x1xf32>
    %cst_11 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %64 = stablehlo.broadcast_in_dim %cst_11, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %65 = stablehlo.divide %63, %64 : tensor<128x1xf32>
    %66 = stablehlo.add %61, %65 : tensor<128x1xf32>
    %cst_12 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %67 = stablehlo.broadcast_in_dim %cst_12, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %68 = stablehlo.divide %42, %67 : tensor<128x1xf32>
    %69 = stablehlo.subtract %66, %68 : tensor<128x1xf32>
    %cst_13 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
    %70 = stablehlo.broadcast_in_dim %cst_13, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %71 = stablehlo.divide %43, %70 : tensor<128x1xf32>
    %72 = stablehlo.subtract %69, %71 : tensor<128x1xf32>
    %cst_14 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %73 = stablehlo.broadcast_in_dim %cst_14, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %74 = stablehlo.divide %44, %73 : tensor<128x1xf32>
    %75 = stablehlo.add %72, %74 : tensor<128x1xf32>
    %cst_15 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %76 = stablehlo.broadcast_in_dim %cst_15, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %77 = stablehlo.divide %11, %76 : tensor<128x1xf32>
    %cst_16 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
    %78 = stablehlo.broadcast_in_dim %cst_16, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %79 = stablehlo.subtract %78, %77 : tensor<128x1xf32>
    %cst_17 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
    %80 = stablehlo.broadcast_in_dim %cst_17, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %81 = stablehlo.multiply %80, %41 : tensor<128x1xf32>
    %cst_18 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %82 = stablehlo.broadcast_in_dim %cst_18, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %83 = stablehlo.divide %81, %82 : tensor<128x1xf32>
    %84 = stablehlo.subtract %79, %83 : tensor<128x1xf32>
    %cst_19 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
    %85 = stablehlo.broadcast_in_dim %cst_19, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %86 = stablehlo.multiply %85, %42 : tensor<128x1xf32>
    %cst_20 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %87 = stablehlo.broadcast_in_dim %cst_20, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %88 = stablehlo.divide %86, %87 : tensor<128x1xf32>
    %89 = stablehlo.add %84, %88 : tensor<128x1xf32>
    %cst_21 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %90 = stablehlo.broadcast_in_dim %cst_21, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %91 = stablehlo.divide %43, %90 : tensor<128x1xf32>
    %92 = stablehlo.add %89, %91 : tensor<128x1xf32>
    %cst_22 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %93 = stablehlo.broadcast_in_dim %cst_22, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %94 = stablehlo.divide %44, %93 : tensor<128x1xf32>
    %95 = stablehlo.subtract %92, %94 : tensor<128x1xf32>
    %cst_23 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %96 = stablehlo.broadcast_in_dim %cst_23, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %97 = stablehlo.multiply %96, %41 : tensor<128x1xf32>
    %cst_24 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %98 = stablehlo.broadcast_in_dim %cst_24, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %99 = stablehlo.divide %97, %98 : tensor<128x1xf32>
    %100 = stablehlo.add %11, %99 : tensor<128x1xf32>
    %cst_25 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
    %101 = stablehlo.broadcast_in_dim %cst_25, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %102 = stablehlo.multiply %101, %42 : tensor<128x1xf32>
    %cst_26 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %103 = stablehlo.broadcast_in_dim %cst_26, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %104 = stablehlo.divide %102, %103 : tensor<128x1xf32>
    %105 = stablehlo.subtract %100, %104 : tensor<128x1xf32>
    %cst_27 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
    %106 = stablehlo.broadcast_in_dim %cst_27, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %107 = stablehlo.divide %43, %106 : tensor<128x1xf32>
    %108 = stablehlo.subtract %105, %107 : tensor<128x1xf32>
    %cst_28 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %109 = stablehlo.broadcast_in_dim %cst_28, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %110 = stablehlo.divide %44, %109 : tensor<128x1xf32>
    %111 = stablehlo.add %108, %110 : tensor<128x1xf32>
    %cst_29 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %112 = stablehlo.broadcast_in_dim %cst_29, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %113 = stablehlo.divide %11, %112 : tensor<128x1xf32>
    %114 = stablehlo.negate %113 : tensor<128x1xf32>
    %cst_30 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %115 = stablehlo.broadcast_in_dim %cst_30, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %116 = stablehlo.divide %41, %115 : tensor<128x1xf32>
    %117 = stablehlo.subtract %114, %116 : tensor<128x1xf32>
    %cst_31 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
    %118 = stablehlo.broadcast_in_dim %cst_31, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %119 = stablehlo.multiply %118, %42 : tensor<128x1xf32>
    %cst_32 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %120 = stablehlo.broadcast_in_dim %cst_32, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %121 = stablehlo.divide %119, %120 : tensor<128x1xf32>
    %122 = stablehlo.add %117, %121 : tensor<128x1xf32>
    %cst_33 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %123 = stablehlo.broadcast_in_dim %cst_33, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %124 = stablehlo.divide %43, %123 : tensor<128x1xf32>
    %125 = stablehlo.add %122, %124 : tensor<128x1xf32>
    %cst_34 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %126 = stablehlo.broadcast_in_dim %cst_34, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %127 = stablehlo.divide %44, %126 : tensor<128x1xf32>
    %128 = stablehlo.subtract %125, %127 : tensor<128x1xf32>
    %cst_35 = stablehlo.constant dense<3.000000e+01> : tensor<f32>
    %129 = stablehlo.broadcast_in_dim %cst_35, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %130 = stablehlo.divide %11, %129 : tensor<128x1xf32>
    %cst_36 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %131 = stablehlo.broadcast_in_dim %cst_36, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %132 = stablehlo.divide %42, %131 : tensor<128x1xf32>
    %133 = stablehlo.subtract %130, %132 : tensor<128x1xf32>
    %cst_37 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
    %134 = stablehlo.broadcast_in_dim %cst_37, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %135 = stablehlo.divide %44, %134 : tensor<128x1xf32>
    %136 = stablehlo.add %133, %135 : tensor<128x1xf32>
    %137 = stablehlo.slice %40 [0:128, 0:128, 0:1] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %138 = stablehlo.reshape %137 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %139 = stablehlo.broadcast_in_dim %58, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %140 = stablehlo.multiply %139, %138 : tensor<128x128xf32>
    %141 = stablehlo.slice %40 [0:128, 0:128, 1:2] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %142 = stablehlo.reshape %141 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %143 = stablehlo.broadcast_in_dim %75, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %144 = stablehlo.multiply %143, %142 : tensor<128x128xf32>
    %145 = stablehlo.add %140, %144 : tensor<128x128xf32>
    %146 = stablehlo.slice %40 [0:128, 0:128, 2:3] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %147 = stablehlo.reshape %146 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %148 = stablehlo.broadcast_in_dim %95, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %149 = stablehlo.multiply %148, %147 : tensor<128x128xf32>
    %150 = stablehlo.add %145, %149 : tensor<128x128xf32>
    %151 = stablehlo.slice %40 [0:128, 0:128, 3:4] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %152 = stablehlo.reshape %151 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %153 = stablehlo.broadcast_in_dim %111, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %154 = stablehlo.multiply %153, %152 : tensor<128x128xf32>
    %155 = stablehlo.add %150, %154 : tensor<128x128xf32>
    %156 = stablehlo.slice %40 [0:128, 0:128, 4:5] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %157 = stablehlo.reshape %156 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %158 = stablehlo.broadcast_in_dim %128, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %159 = stablehlo.multiply %158, %157 : tensor<128x128xf32>
    %160 = stablehlo.add %155, %159 : tensor<128x128xf32>
    %161 = stablehlo.slice %40 [0:128, 0:128, 5:6] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %162 = stablehlo.reshape %161 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %163 = stablehlo.broadcast_in_dim %136, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %164 = stablehlo.multiply %163, %162 : tensor<128x128xf32>
    %165 = stablehlo.add %160, %164 : tensor<128x128xf32>
    return %165 : tensor<128x128xf32>
  }
  func.func private @remainder(%arg0: tensor<128x128x6xi32>, %arg1: tensor<i32>) -> tensor<128x128x6xi32> {
    %0 = stablehlo.convert %arg1 : tensor<i32>
    %c = stablehlo.constant dense<0> : tensor<i32>
    %1 = stablehlo.compare  EQ, %0, %c,  SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
    %c_0 = stablehlo.constant dense<1> : tensor<i32>
    %2 = call @_where(%1, %c_0, %0) : (tensor<i1>, tensor<i32>, tensor<i32>) -> tensor<i32>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %4 = stablehlo.remainder %arg0, %3 : tensor<128x128x6xi32>
    %c_1 = stablehlo.constant dense<0> : tensor<i32>
    %5 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %6 = stablehlo.compare  NE, %4, %5,  SIGNED : (tensor<128x128x6xi32>, tensor<128x128x6xi32>) -> tensor<128x128x6xi1>
    %c_2 = stablehlo.constant dense<0> : tensor<i32>
    %7 = stablehlo.broadcast_in_dim %c_2, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %8 = stablehlo.compare  LT, %4, %7,  SIGNED : (tensor<128x128x6xi32>, tensor<128x128x6xi32>) -> tensor<128x128x6xi1>
    %c_3 = stablehlo.constant dense<0> : tensor<i32>
    %9 = stablehlo.compare  LT, %2, %c_3,  SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
    %10 = stablehlo.broadcast_in_dim %9, dims = [] : (tensor<i1>) -> tensor<128x128x6xi1>
    %11 = stablehlo.compare  NE, %8, %10,  UNSIGNED : (tensor<128x128x6xi1>, tensor<128x128x6xi1>) -> tensor<128x128x6xi1>
    %12 = stablehlo.and %11, %6 : tensor<128x128x6xi1>
    %13 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %14 = stablehlo.add %4, %13 : tensor<128x128x6xi32>
    %15 = stablehlo.select %12, %14, %4 : tensor<128x128x6xi1>, tensor<128x128x6xi32>
    return %15 : tensor<128x128x6xi32>
  }
  func.func private @_where(%arg0: tensor<i1>, %arg1: tensor<i32>, %arg2: tensor<i32>) -> tensor<i32> {
    %0 = stablehlo.select %arg0, %arg1, %arg2 : tensor<i1>, tensor<i32>
    return %0 : tensor<i32>
  }
  func.func private @solve_poisson(%arg0: tensor<128x128xf32>, %arg1: tensor<65xf32>, %arg2: tensor<f32>) -> (tensor<128xf32>, tensor<128xf32>, tensor<128xf32>) {
    %cst = stablehlo.constant dense<0.000000e+00> : tensor<f32>
    %0 = stablehlo.reduce(%arg0 init: %cst) applies stablehlo.add across dimensions = [1] : (tensor<128x128xf32>, tensor<f32>) -> tensor<128xf32>
    %1 = stablehlo.convert %arg2 : tensor<f32>
    %2 = stablehlo.broadcast_in_dim %1, dims = [] : (tensor<f32>) -> tensor<128xf32>
    %3 = stablehlo.multiply %0, %2 : tensor<128xf32>
    %cst_0 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
    %4 = stablehlo.broadcast_in_dim %cst_0, dims = [] : (tensor<f32>) -> tensor<128xf32>
    %5 = stablehlo.subtract %3, %4 : tensor<128xf32>
    %6 = call @fft(%5) : (tensor<128xf32>) -> tensor<65xcomplex<f32>>
    %cst_1 = stablehlo.constant dense<(-0.000000e+00,-1.000000e+00)> : tensor<complex<f32>>
    %7 = stablehlo.broadcast_in_dim %cst_1, dims = [] : (tensor<complex<f32>>) -> tensor<65xcomplex<f32>>
    %8 = stablehlo.multiply %7, %6 : tensor<65xcomplex<f32>>
    %9 = stablehlo.convert %arg1 : (tensor<65xf32>) -> tensor<65xcomplex<f32>>
    %10 = stablehlo.multiply %8, %9 : tensor<65xcomplex<f32>>
    %11 = call @fft_38(%10) : (tensor<65xcomplex<f32>>) -> tensor<128xf32>
    %12 = stablehlo.multiply %arg1, %arg1 : tensor<65xf32>
    %13 = stablehlo.convert %12 : (tensor<65xf32>) -> tensor<65xcomplex<f32>>
    %14 = stablehlo.multiply %6, %13 : tensor<65xcomplex<f32>>
    %15 = call @fft_38(%14) : (tensor<65xcomplex<f32>>) -> tensor<128xf32>
    return %11, %5, %15 : tensor<128xf32>, tensor<128xf32>, tensor<128xf32>
  }
  func.func private @fft(%arg0: tensor<128xf32>) -> tensor<65xcomplex<f32>> {
    %0 = stablehlo.fft %arg0, type =  RFFT, length = [128] : (tensor<128xf32>) -> tensor<65xcomplex<f32>>
    return %0 : tensor<65xcomplex<f32>>
  }
  func.func private @fft_38(%arg0: tensor<65xcomplex<f32>>) -> tensor<128xf32> {
    %0 = stablehlo.fft %arg0, type =  IRFFT, length = [128] : (tensor<65xcomplex<f32>>) -> tensor<128xf32>
    return %0 : tensor<128xf32>
  }
  func.func private @advect_1d_vectorized_40(%arg0: tensor<128x128xf32>, %arg1: tensor<128xf32>, %arg2: tensor<f32>, %arg3: tensor<f32>, %arg4: tensor<6xi32>) -> tensor<128x128xf32> {
    %0 = stablehlo.iota dim = 0 : tensor<128xi32>
    %1 = stablehlo.broadcast_in_dim %arg1, dims = [0] : (tensor<128xf32>) -> tensor<128x1xf32>
    %2 = stablehlo.convert %arg2 : tensor<f32>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %4 = stablehlo.multiply %1, %3 : tensor<128x1xf32>
    %5 = stablehlo.convert %arg3 : tensor<f32>
    %6 = stablehlo.broadcast_in_dim %5, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %7 = stablehlo.divide %4, %6 : tensor<128x1xf32>
    %8 = stablehlo.floor %7 : tensor<128x1xf32>
    %9 = stablehlo.subtract %7, %8 : tensor<128x1xf32>
    %cst = stablehlo.constant dense<1.000000e+00> : tensor<f32>
    %10 = stablehlo.broadcast_in_dim %cst, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %11 = stablehlo.subtract %10, %9 : tensor<128x1xf32>
    %12 = stablehlo.broadcast_in_dim %0, dims = [1] : (tensor<128xi32>) -> tensor<1x128xi32>
    %13 = stablehlo.convert %8 : (tensor<128x1xf32>) -> tensor<128x1xi32>
    %14 = stablehlo.broadcast_in_dim %12, dims = [0, 1] : (tensor<1x128xi32>) -> tensor<128x128xi32>
    %15 = stablehlo.broadcast_in_dim %13, dims = [0, 1] : (tensor<128x1xi32>) -> tensor<128x128xi32>
    %16 = stablehlo.subtract %14, %15 : tensor<128x128xi32>
    %c = stablehlo.constant dense<1> : tensor<i32>
    %17 = stablehlo.broadcast_in_dim %c, dims = [] : (tensor<i32>) -> tensor<128x128xi32>
    %18 = stablehlo.subtract %16, %17 : tensor<128x128xi32>
    %19 = stablehlo.broadcast_in_dim %18, dims = [0, 1] : (tensor<128x128xi32>) -> tensor<128x128x1xi32>
    %20 = stablehlo.broadcast_in_dim %arg4, dims = [2] : (tensor<6xi32>) -> tensor<1x1x6xi32>
    %21 = stablehlo.broadcast_in_dim %19, dims = [0, 1, 2] : (tensor<128x128x1xi32>) -> tensor<128x128x6xi32>
    %22 = stablehlo.broadcast_in_dim %20, dims = [0, 1, 2] : (tensor<1x1x6xi32>) -> tensor<128x128x6xi32>
    %23 = stablehlo.add %21, %22 : tensor<128x128x6xi32>
    %c_0 = stablehlo.constant dense<0> : tensor<i32>
    %24 = stablehlo.broadcast_in_dim %c_0, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %25 = stablehlo.compare  GE, %23, %24,  SIGNED : (tensor<128x128x6xi32>, tensor<128x128x6xi32>) -> tensor<128x128x6xi1>
    %c_1 = stablehlo.constant dense<128> : tensor<i32>
    %26 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %27 = stablehlo.compare  LT, %23, %26,  SIGNED : (tensor<128x128x6xi32>, tensor<128x128x6xi32>) -> tensor<128x128x6xi1>
    %28 = stablehlo.and %25, %27 : tensor<128x128x6xi1>
    %c_2 = stablehlo.constant dense<0> : tensor<i32>
    %c_3 = stablehlo.constant dense<127> : tensor<i32>
    %29 = call @clip(%23, %c_2, %c_3) : (tensor<128x128x6xi32>, tensor<i32>, tensor<i32>) -> tensor<128x128x6xi32>
    %30 = stablehlo.iota dim = 0 : tensor<128xi32>
    %31 = stablehlo.broadcast_in_dim %30, dims = [0] : (tensor<128xi32>) -> tensor<128x1x1xi32>
    %c_4 = stablehlo.constant dense<128> : tensor<i32>
    %32 = stablehlo.broadcast_in_dim %c_4, dims = [] : (tensor<i32>) -> tensor<128x1x1xi32>
    %33 = stablehlo.multiply %31, %32 : tensor<128x1x1xi32>
    %34 = stablehlo.broadcast_in_dim %33, dims = [0, 1, 2] : (tensor<128x1x1xi32>) -> tensor<128x128x6xi32>
    %35 = stablehlo.add %34, %29 : tensor<128x128x6xi32>
    %36 = stablehlo.reshape %arg0 : (tensor<128x128xf32>) -> tensor<16384xf32>
    %37 = stablehlo.reshape %35 : (tensor<128x128x6xi32>) -> tensor<98304xi32>
    %c_5 = stablehlo.constant dense<0> : tensor<i32>
    %38 = stablehlo.broadcast_in_dim %c_5, dims = [] : (tensor<i32>) -> tensor<98304xi32>
    %39 = stablehlo.compare  LT, %37, %38,  SIGNED : (tensor<98304xi32>, tensor<98304xi32>) -> tensor<98304xi1>
    %c_6 = stablehlo.constant dense<16384> : tensor<i32>
    %40 = stablehlo.broadcast_in_dim %c_6, dims = [] : (tensor<i32>) -> tensor<98304xi32>
    %41 = stablehlo.add %37, %40 : tensor<98304xi32>
    %42 = stablehlo.select %39, %41, %37 : tensor<98304xi1>, tensor<98304xi32>
    %43 = stablehlo.broadcast_in_dim %42, dims = [0] : (tensor<98304xi32>) -> tensor<98304x1xi32>
    %44 = "stablehlo.gather"(%36, %43) <{dimension_numbers = #stablehlo.gather<collapsed_slice_dims = [0], start_index_map = [0], index_vector_dim = 1>, indices_are_sorted = false, slice_sizes = array<i64: 1>}> : (tensor<16384xf32>, tensor<98304x1xi32>) -> tensor<98304xf32>
    %45 = stablehlo.reshape %44 : (tensor<98304xf32>) -> tensor<128x128x6xf32>
    %cst_7 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
    %46 = call @_where_41(%28, %45, %cst_7) : (tensor<128x128x6xi1>, tensor<128x128x6xf32>, tensor<f32>) -> tensor<128x128x6xf32>
    %47 = stablehlo.multiply %11, %11 : tensor<128x1xf32>
    %48 = stablehlo.multiply %47, %11 : tensor<128x1xf32>
    %49 = stablehlo.multiply %48, %11 : tensor<128x1xf32>
    %50 = stablehlo.multiply %49, %11 : tensor<128x1xf32>
    %cst_8 = stablehlo.constant dense<2.000000e+01> : tensor<f32>
    %51 = stablehlo.broadcast_in_dim %cst_8, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %52 = stablehlo.divide %11, %51 : tensor<128x1xf32>
    %cst_9 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %53 = stablehlo.broadcast_in_dim %cst_9, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %54 = stablehlo.divide %47, %53 : tensor<128x1xf32>
    %55 = stablehlo.subtract %52, %54 : tensor<128x1xf32>
    %cst_10 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %56 = stablehlo.broadcast_in_dim %cst_10, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %57 = stablehlo.divide %48, %56 : tensor<128x1xf32>
    %58 = stablehlo.subtract %55, %57 : tensor<128x1xf32>
    %cst_11 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %59 = stablehlo.broadcast_in_dim %cst_11, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %60 = stablehlo.divide %49, %59 : tensor<128x1xf32>
    %61 = stablehlo.add %58, %60 : tensor<128x1xf32>
    %cst_12 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
    %62 = stablehlo.broadcast_in_dim %cst_12, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %63 = stablehlo.divide %50, %62 : tensor<128x1xf32>
    %64 = stablehlo.subtract %61, %63 : tensor<128x1xf32>
    %cst_13 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %65 = stablehlo.broadcast_in_dim %cst_13, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %66 = stablehlo.divide %11, %65 : tensor<128x1xf32>
    %67 = stablehlo.negate %66 : tensor<128x1xf32>
    %cst_14 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %68 = stablehlo.broadcast_in_dim %cst_14, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %69 = stablehlo.multiply %68, %47 : tensor<128x1xf32>
    %cst_15 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %70 = stablehlo.broadcast_in_dim %cst_15, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %71 = stablehlo.divide %69, %70 : tensor<128x1xf32>
    %72 = stablehlo.add %67, %71 : tensor<128x1xf32>
    %cst_16 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %73 = stablehlo.broadcast_in_dim %cst_16, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %74 = stablehlo.divide %48, %73 : tensor<128x1xf32>
    %75 = stablehlo.subtract %72, %74 : tensor<128x1xf32>
    %cst_17 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
    %76 = stablehlo.broadcast_in_dim %cst_17, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %77 = stablehlo.divide %49, %76 : tensor<128x1xf32>
    %78 = stablehlo.subtract %75, %77 : tensor<128x1xf32>
    %cst_18 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %79 = stablehlo.broadcast_in_dim %cst_18, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %80 = stablehlo.divide %50, %79 : tensor<128x1xf32>
    %81 = stablehlo.add %78, %80 : tensor<128x1xf32>
    %cst_19 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %82 = stablehlo.broadcast_in_dim %cst_19, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %83 = stablehlo.divide %11, %82 : tensor<128x1xf32>
    %cst_20 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
    %84 = stablehlo.broadcast_in_dim %cst_20, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %85 = stablehlo.subtract %84, %83 : tensor<128x1xf32>
    %cst_21 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
    %86 = stablehlo.broadcast_in_dim %cst_21, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %87 = stablehlo.multiply %86, %47 : tensor<128x1xf32>
    %cst_22 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %88 = stablehlo.broadcast_in_dim %cst_22, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %89 = stablehlo.divide %87, %88 : tensor<128x1xf32>
    %90 = stablehlo.subtract %85, %89 : tensor<128x1xf32>
    %cst_23 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
    %91 = stablehlo.broadcast_in_dim %cst_23, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %92 = stablehlo.multiply %91, %48 : tensor<128x1xf32>
    %cst_24 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %93 = stablehlo.broadcast_in_dim %cst_24, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %94 = stablehlo.divide %92, %93 : tensor<128x1xf32>
    %95 = stablehlo.add %90, %94 : tensor<128x1xf32>
    %cst_25 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %96 = stablehlo.broadcast_in_dim %cst_25, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %97 = stablehlo.divide %49, %96 : tensor<128x1xf32>
    %98 = stablehlo.add %95, %97 : tensor<128x1xf32>
    %cst_26 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %99 = stablehlo.broadcast_in_dim %cst_26, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %100 = stablehlo.divide %50, %99 : tensor<128x1xf32>
    %101 = stablehlo.subtract %98, %100 : tensor<128x1xf32>
    %cst_27 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %102 = stablehlo.broadcast_in_dim %cst_27, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %103 = stablehlo.multiply %102, %47 : tensor<128x1xf32>
    %cst_28 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %104 = stablehlo.broadcast_in_dim %cst_28, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %105 = stablehlo.divide %103, %104 : tensor<128x1xf32>
    %106 = stablehlo.add %11, %105 : tensor<128x1xf32>
    %cst_29 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
    %107 = stablehlo.broadcast_in_dim %cst_29, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %108 = stablehlo.multiply %107, %48 : tensor<128x1xf32>
    %cst_30 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %109 = stablehlo.broadcast_in_dim %cst_30, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %110 = stablehlo.divide %108, %109 : tensor<128x1xf32>
    %111 = stablehlo.subtract %106, %110 : tensor<128x1xf32>
    %cst_31 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
    %112 = stablehlo.broadcast_in_dim %cst_31, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %113 = stablehlo.divide %49, %112 : tensor<128x1xf32>
    %114 = stablehlo.subtract %111, %113 : tensor<128x1xf32>
    %cst_32 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %115 = stablehlo.broadcast_in_dim %cst_32, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %116 = stablehlo.divide %50, %115 : tensor<128x1xf32>
    %117 = stablehlo.add %114, %116 : tensor<128x1xf32>
    %cst_33 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %118 = stablehlo.broadcast_in_dim %cst_33, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %119 = stablehlo.divide %11, %118 : tensor<128x1xf32>
    %120 = stablehlo.negate %119 : tensor<128x1xf32>
    %cst_34 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %121 = stablehlo.broadcast_in_dim %cst_34, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %122 = stablehlo.divide %47, %121 : tensor<128x1xf32>
    %123 = stablehlo.subtract %120, %122 : tensor<128x1xf32>
    %cst_35 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
    %124 = stablehlo.broadcast_in_dim %cst_35, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %125 = stablehlo.multiply %124, %48 : tensor<128x1xf32>
    %cst_36 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %126 = stablehlo.broadcast_in_dim %cst_36, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %127 = stablehlo.divide %125, %126 : tensor<128x1xf32>
    %128 = stablehlo.add %123, %127 : tensor<128x1xf32>
    %cst_37 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %129 = stablehlo.broadcast_in_dim %cst_37, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %130 = stablehlo.divide %49, %129 : tensor<128x1xf32>
    %131 = stablehlo.add %128, %130 : tensor<128x1xf32>
    %cst_38 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %132 = stablehlo.broadcast_in_dim %cst_38, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %133 = stablehlo.divide %50, %132 : tensor<128x1xf32>
    %134 = stablehlo.subtract %131, %133 : tensor<128x1xf32>
    %cst_39 = stablehlo.constant dense<3.000000e+01> : tensor<f32>
    %135 = stablehlo.broadcast_in_dim %cst_39, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %136 = stablehlo.divide %11, %135 : tensor<128x1xf32>
    %cst_40 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %137 = stablehlo.broadcast_in_dim %cst_40, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %138 = stablehlo.divide %48, %137 : tensor<128x1xf32>
    %139 = stablehlo.subtract %136, %138 : tensor<128x1xf32>
    %cst_41 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
    %140 = stablehlo.broadcast_in_dim %cst_41, dims = [] : (tensor<f32>) -> tensor<128x1xf32>
    %141 = stablehlo.divide %50, %140 : tensor<128x1xf32>
    %142 = stablehlo.add %139, %141 : tensor<128x1xf32>
    %143 = stablehlo.slice %46 [0:128, 0:128, 0:1] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %144 = stablehlo.reshape %143 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %145 = stablehlo.broadcast_in_dim %64, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %146 = stablehlo.multiply %145, %144 : tensor<128x128xf32>
    %147 = stablehlo.slice %46 [0:128, 0:128, 1:2] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %148 = stablehlo.reshape %147 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %149 = stablehlo.broadcast_in_dim %81, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %150 = stablehlo.multiply %149, %148 : tensor<128x128xf32>
    %151 = stablehlo.add %146, %150 : tensor<128x128xf32>
    %152 = stablehlo.slice %46 [0:128, 0:128, 2:3] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %153 = stablehlo.reshape %152 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %154 = stablehlo.broadcast_in_dim %101, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %155 = stablehlo.multiply %154, %153 : tensor<128x128xf32>
    %156 = stablehlo.add %151, %155 : tensor<128x128xf32>
    %157 = stablehlo.slice %46 [0:128, 0:128, 3:4] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %158 = stablehlo.reshape %157 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %159 = stablehlo.broadcast_in_dim %117, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %160 = stablehlo.multiply %159, %158 : tensor<128x128xf32>
    %161 = stablehlo.add %156, %160 : tensor<128x128xf32>
    %162 = stablehlo.slice %46 [0:128, 0:128, 4:5] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %163 = stablehlo.reshape %162 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %164 = stablehlo.broadcast_in_dim %134, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %165 = stablehlo.multiply %164, %163 : tensor<128x128xf32>
    %166 = stablehlo.add %161, %165 : tensor<128x128xf32>
    %167 = stablehlo.slice %46 [0:128, 0:128, 5:6] : (tensor<128x128x6xf32>) -> tensor<128x128x1xf32>
    %168 = stablehlo.reshape %167 : (tensor<128x128x1xf32>) -> tensor<128x128xf32>
    %169 = stablehlo.broadcast_in_dim %142, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
    %170 = stablehlo.multiply %169, %168 : tensor<128x128xf32>
    %171 = stablehlo.add %166, %170 : tensor<128x128xf32>
    return %171 : tensor<128x128xf32>
  }
  func.func private @clip(%arg0: tensor<128x128x6xi32>, %arg1: tensor<i32>, %arg2: tensor<i32>) -> tensor<128x128x6xi32> {
    %0 = stablehlo.convert %arg1 : tensor<i32>
    %1 = stablehlo.broadcast_in_dim %0, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %2 = stablehlo.maximum %1, %arg0 : tensor<128x128x6xi32>
    %3 = stablehlo.convert %arg2 : tensor<i32>
    %4 = stablehlo.broadcast_in_dim %3, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %5 = stablehlo.minimum %4, %2 : tensor<128x128x6xi32>
    return %5 : tensor<128x128x6xi32>
  }
  func.func private @_where_41(%arg0: tensor<128x128x6xi1>, %arg1: tensor<128x128x6xf32>, %arg2: tensor<f32>) -> tensor<128x128x6xf32> {
    %0 = stablehlo.convert %arg2 : tensor<f32>
    %1 = stablehlo.broadcast_in_dim %0, dims = [] : (tensor<f32>) -> tensor<128x128x6xf32>
    %2 = stablehlo.select %arg0, %arg1, %1 : tensor<128x128x6xi1>, tensor<128x128x6xf32>
    return %2 : tensor<128x128x6xf32>
  }
}
