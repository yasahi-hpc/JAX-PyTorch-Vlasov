module @jit_run_chunk attributes {mhlo.num_partitions = 1 : i32, mhlo.num_replicas = 1 : i32} {
  func.func public @main(%arg0: tensor<128xf32>, %arg1: tensor<128xf32>, %arg2: tensor<65xf32>, %arg3: tensor<6xi32>, %arg4: tensor<128xf32>, %arg5: tensor<128xf32>, %arg6: tensor<128x128xf32>, %arg7: tensor<128xf32>, %arg8: tensor<f32>, %arg9: tensor<i32>) -> (tensor<128xf32> {jax.result_info = "result[0][0]"}, tensor<128xf32> {jax.result_info = "result[0][1]"}, tensor<65xf32> {jax.result_info = "result[0][2]"}, tensor<6xi32> {jax.result_info = "result[0][3]"}, tensor<128xf32> {jax.result_info = "result[1][0]"}, tensor<128xf32> {jax.result_info = "result[1][1]"}, tensor<128x128xf32> {jax.result_info = "result[2][0]"}, tensor<128xf32> {jax.result_info = "result[2][1]"}, tensor<f32> {jax.result_info = "result[3]"}, tensor<i32> {jax.result_info = "result[4]"}) {
    %cst = stablehlo.constant dense<"0xFA0C3A3F0A2F3F3F1A51443F2A73493F3A954E3F4AB7533F5AD9583F6AFB5D3F7A1D633F8A3F683F9C616D3FAC83723FBEA5773FCEC77C3F80EEF43BA07DE13CD0DF423D68808A3DF890B33D78A1DC3DFCD8023E3C61173E7CE92B3EBC71403EFCF9543E3C82693E7C0A7E3E5E49893E7E8D933E9ED19D3EBE15A83EE059B23E009EBC3E20E2C63E4026D13E606ADB3E82AEE53EA2F2EF3EC236FA3E723D023F825F073F92810C3FA2A3113FB2C5163FC4E71B3FD409213FE42B263FF44D2B3F0570303F1592353F25B43A3F35D63F3F45F8443F561A4A3F663C4F3F765E543F8680593F96A25E3FA8C4633FB8E6683FC8086E3FD82A733FE84C783FF86E7D3F0242243C0363F63C83524D3DC2B98F3D42CAB83DC3DAE13DA275053EE6FD193E26862E3E6B0E433EAC96573EEC1E6C3E9653803EB6978A3ED6DB943EF61F9F3E1664A93E36A8B33E56ECBD3E7630C83E9974D23EB9B8DC3ED9FCE63EF940F13E1C85FB3E9EE4023FAE06083FBE280D3FCE4A123FDE6C173FEE8E1C3FFEB0213F10D3263F21F52B3F3117313F4139363F515B3B3F617D403F719F453F81C14A3F91E34F3FA205553FB2275A3FC2495F3FD26B643FE38D693FF3AF6E3F03D2733F13F4783F23167E3F800C4E3C20A4053D40C5573D20F3943DA003BE3D2014E73D5812083E989A1C3ED822313E18AB453E58335A3E98BB6E3EECA1813E0CE68B3E"> : tensor<128xf32>
    %cst_0 = stablehlo.constant dense<[0.000000e+00, 2.000000e+00, 1.000000e+00, 0.666666686, 5.000000e-01, 4.000000e-01, 0.333333343, 0.285714298, 2.500000e-01, 0.222222224, 2.000000e-01, 0.181818187, 0.166666672, 0.153846174, 0.142857149, 0.13333334, 1.250000e-01, 0.117647059, 0.111111112, 0.105263159, 1.000000e-01, 0.095238097, 0.0909090936, 0.0869565233, 0.0833333358, 8.000000e-02, 0.0769230872, 0.0740740672, 0.0714285746, 0.068965517, 0.0666666701, 0.0645161271, 6.250000e-02, 0.0606060587, 0.0588235296, 0.0571428575, 0.055555556, 0.0540540554, 0.0526315793, 0.051282052, 5.000000e-02, 0.048780486, 0.0476190485, 0.0465116277, 0.0454545468, 0.0444444455, 0.0434782617, 0.0425531901, 0.0416666679, 0.0408163294, 4.000000e-02, 0.0392156877, 0.0384615436, 0.0377358533, 0.0370370336, 0.0363636352, 0.0357142873, 0.0350877196, 0.0344827585, 0.0338983051, 0.0333333351, 0.0327868834, 0.0322580636, 0.0317460336, 3.125000e-02]> : tensor<65xf32>
    %c = stablehlo.constant dense<0> : tensor<i32>
    %0:6 = stablehlo.while(%iterArg = %cst, %iterArg_3 = %cst_0, %iterArg_4 = %c, %iterArg_5 = %arg6, %iterArg_6 = %arg4, %iterArg_7 = %arg5) : tensor<128xf32>, tensor<65xf32>, tensor<i32>, tensor<128x128xf32>, tensor<128xf32>, tensor<128xf32>
    cond {
      %c_8 = stablehlo.constant dense<3> : tensor<i32>
      %3 = stablehlo.compare LT, %iterArg_4, %c_8, SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
      stablehlo.return %3 : tensor<i1>
    } do {
      %3 = stablehlo.multiply %iterArg, %iterArg : tensor<128xf32>
      %4 = stablehlo.multiply %3, %iterArg : tensor<128xf32>
      %5 = stablehlo.multiply %4, %iterArg : tensor<128xf32>
      %6 = stablehlo.multiply %5, %iterArg : tensor<128xf32>
      %cst_8 = stablehlo.constant dense<2.000000e+01> : tensor<f32>
      %7 = stablehlo.broadcast_in_dim %cst_8, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %8 = stablehlo.divide %iterArg, %7 : tensor<128xf32>
      %cst_9 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %9 = stablehlo.broadcast_in_dim %cst_9, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %10 = stablehlo.divide %3, %9 : tensor<128xf32>
      %11 = stablehlo.subtract %8, %10 : tensor<128xf32>
      %cst_10 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %12 = stablehlo.broadcast_in_dim %cst_10, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %13 = stablehlo.divide %4, %12 : tensor<128xf32>
      %14 = stablehlo.subtract %11, %13 : tensor<128xf32>
      %cst_11 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %15 = stablehlo.broadcast_in_dim %cst_11, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %16 = stablehlo.divide %5, %15 : tensor<128xf32>
      %17 = stablehlo.add %14, %16 : tensor<128xf32>
      %cst_12 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %18 = stablehlo.broadcast_in_dim %cst_12, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %19 = stablehlo.divide %6, %18 : tensor<128xf32>
      %20 = stablehlo.subtract %17, %19 : tensor<128xf32>
      %cst_13 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %21 = stablehlo.broadcast_in_dim %cst_13, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %22 = stablehlo.divide %iterArg, %21 : tensor<128xf32>
      %23 = stablehlo.negate %22 : tensor<128xf32>
      %cst_14 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %24 = stablehlo.broadcast_in_dim %cst_14, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %25 = stablehlo.multiply %24, %3 : tensor<128xf32>
      %cst_15 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %26 = stablehlo.broadcast_in_dim %cst_15, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %27 = stablehlo.divide %25, %26 : tensor<128xf32>
      %28 = stablehlo.add %23, %27 : tensor<128xf32>
      %cst_16 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %29 = stablehlo.broadcast_in_dim %cst_16, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %30 = stablehlo.divide %4, %29 : tensor<128xf32>
      %31 = stablehlo.subtract %28, %30 : tensor<128xf32>
      %cst_17 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %32 = stablehlo.broadcast_in_dim %cst_17, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %33 = stablehlo.divide %5, %32 : tensor<128xf32>
      %34 = stablehlo.subtract %31, %33 : tensor<128xf32>
      %cst_18 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %35 = stablehlo.broadcast_in_dim %cst_18, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %36 = stablehlo.divide %6, %35 : tensor<128xf32>
      %37 = stablehlo.add %34, %36 : tensor<128xf32>
      %cst_19 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %38 = stablehlo.broadcast_in_dim %cst_19, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %39 = stablehlo.divide %iterArg, %38 : tensor<128xf32>
      %cst_20 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
      %40 = stablehlo.broadcast_in_dim %cst_20, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %41 = stablehlo.subtract %40, %39 : tensor<128xf32>
      %cst_21 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %42 = stablehlo.broadcast_in_dim %cst_21, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %43 = stablehlo.multiply %42, %3 : tensor<128xf32>
      %cst_22 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %44 = stablehlo.broadcast_in_dim %cst_22, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %45 = stablehlo.divide %43, %44 : tensor<128xf32>
      %46 = stablehlo.subtract %41, %45 : tensor<128xf32>
      %cst_23 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %47 = stablehlo.broadcast_in_dim %cst_23, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %48 = stablehlo.multiply %47, %4 : tensor<128xf32>
      %cst_24 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %49 = stablehlo.broadcast_in_dim %cst_24, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %50 = stablehlo.divide %48, %49 : tensor<128xf32>
      %51 = stablehlo.add %46, %50 : tensor<128xf32>
      %cst_25 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %52 = stablehlo.broadcast_in_dim %cst_25, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %53 = stablehlo.divide %5, %52 : tensor<128xf32>
      %54 = stablehlo.add %51, %53 : tensor<128xf32>
      %cst_26 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %55 = stablehlo.broadcast_in_dim %cst_26, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %56 = stablehlo.divide %6, %55 : tensor<128xf32>
      %57 = stablehlo.subtract %54, %56 : tensor<128xf32>
      %cst_27 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %58 = stablehlo.broadcast_in_dim %cst_27, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %59 = stablehlo.multiply %58, %3 : tensor<128xf32>
      %cst_28 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %60 = stablehlo.broadcast_in_dim %cst_28, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %61 = stablehlo.divide %59, %60 : tensor<128xf32>
      %62 = stablehlo.add %iterArg, %61 : tensor<128xf32>
      %cst_29 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %63 = stablehlo.broadcast_in_dim %cst_29, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %64 = stablehlo.multiply %63, %4 : tensor<128xf32>
      %cst_30 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %65 = stablehlo.broadcast_in_dim %cst_30, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %66 = stablehlo.divide %64, %65 : tensor<128xf32>
      %67 = stablehlo.subtract %62, %66 : tensor<128xf32>
      %cst_31 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %68 = stablehlo.broadcast_in_dim %cst_31, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %69 = stablehlo.divide %5, %68 : tensor<128xf32>
      %70 = stablehlo.subtract %67, %69 : tensor<128xf32>
      %cst_32 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %71 = stablehlo.broadcast_in_dim %cst_32, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %72 = stablehlo.divide %6, %71 : tensor<128xf32>
      %73 = stablehlo.add %70, %72 : tensor<128xf32>
      %cst_33 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %74 = stablehlo.broadcast_in_dim %cst_33, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %75 = stablehlo.divide %iterArg, %74 : tensor<128xf32>
      %76 = stablehlo.negate %75 : tensor<128xf32>
      %cst_34 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %77 = stablehlo.broadcast_in_dim %cst_34, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %78 = stablehlo.divide %3, %77 : tensor<128xf32>
      %79 = stablehlo.subtract %76, %78 : tensor<128xf32>
      %cst_35 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %80 = stablehlo.broadcast_in_dim %cst_35, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %81 = stablehlo.multiply %80, %4 : tensor<128xf32>
      %cst_36 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %82 = stablehlo.broadcast_in_dim %cst_36, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %83 = stablehlo.divide %81, %82 : tensor<128xf32>
      %84 = stablehlo.add %79, %83 : tensor<128xf32>
      %cst_37 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %85 = stablehlo.broadcast_in_dim %cst_37, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %86 = stablehlo.divide %5, %85 : tensor<128xf32>
      %87 = stablehlo.add %84, %86 : tensor<128xf32>
      %cst_38 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %88 = stablehlo.broadcast_in_dim %cst_38, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %89 = stablehlo.divide %6, %88 : tensor<128xf32>
      %90 = stablehlo.subtract %87, %89 : tensor<128xf32>
      %cst_39 = stablehlo.constant dense<3.000000e+01> : tensor<f32>
      %91 = stablehlo.broadcast_in_dim %cst_39, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %92 = stablehlo.divide %iterArg, %91 : tensor<128xf32>
      %cst_40 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %93 = stablehlo.broadcast_in_dim %cst_40, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %94 = stablehlo.divide %4, %93 : tensor<128xf32>
      %95 = stablehlo.subtract %92, %94 : tensor<128xf32>
      %cst_41 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %96 = stablehlo.broadcast_in_dim %cst_41, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %97 = stablehlo.divide %6, %96 : tensor<128xf32>
      %98 = stablehlo.add %95, %97 : tensor<128xf32>
      %99 = stablehlo.broadcast_in_dim %20, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %100 = stablehlo.broadcast_in_dim %37, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %101 = stablehlo.broadcast_in_dim %57, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %102 = stablehlo.broadcast_in_dim %73, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %103 = stablehlo.broadcast_in_dim %90, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %104 = stablehlo.broadcast_in_dim %98, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %105 = stablehlo.concatenate %99, %100, %101, %102, %103, %104, dim = 0 : (tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>) -> tensor<6x128xf32>
      %106 = stablehlo.slice %iterArg_5 [0:128, 0:14] : (tensor<128x128xf32>) -> tensor<128x14xf32>
      %107 = func.call @_roll_static(%106) : (tensor<128x14xf32>) -> tensor<128x14xf32>
      %108 = stablehlo.slice %iterArg_5 [0:128, 14:64] : (tensor<128x128xf32>) -> tensor<128x50xf32>
      %109 = func.call @_roll_static_0(%108) : (tensor<128x50xf32>) -> tensor<128x50xf32>
      %110 = stablehlo.slice %iterArg_5 [0:128, 64:114] : (tensor<128x128xf32>) -> tensor<128x50xf32>
      %111 = func.call @_roll_static_1(%110) : (tensor<128x50xf32>) -> tensor<128x50xf32>
      %112 = stablehlo.slice %iterArg_5 [0:128, 114:128] : (tensor<128x128xf32>) -> tensor<128x14xf32>
      %113 = func.call @_roll_static_2(%112) : (tensor<128x14xf32>) -> tensor<128x14xf32>
      %114 = stablehlo.concatenate %107, %109, %111, %113, dim = 1 : (tensor<128x14xf32>, tensor<128x50xf32>, tensor<128x50xf32>, tensor<128x14xf32>) -> tensor<128x128xf32>
      %cst_42 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %115 = stablehlo.broadcast_in_dim %cst_42, dims = [] : (tensor<f32>) -> tensor<128x128xf32>
      %116 = func.call @_roll_static_3(%114) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %117 = stablehlo.slice %105 [0:1, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %118 = stablehlo.reshape %117 : (tensor<1x128xf32>) -> tensor<128xf32>
      %119 = stablehlo.broadcast_in_dim %118, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %120 = stablehlo.broadcast_in_dim %119, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %121 = stablehlo.multiply %116, %120 : tensor<128x128xf32>
      %122 = stablehlo.add %115, %121 : tensor<128x128xf32>
      %123 = func.call @_roll_static_4(%114) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %124 = stablehlo.slice %105 [1:2, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %125 = stablehlo.reshape %124 : (tensor<1x128xf32>) -> tensor<128xf32>
      %126 = stablehlo.broadcast_in_dim %125, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %127 = stablehlo.broadcast_in_dim %126, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %128 = stablehlo.multiply %123, %127 : tensor<128x128xf32>
      %129 = stablehlo.add %122, %128 : tensor<128x128xf32>
      %130 = func.call @_roll_static_5(%114) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %131 = stablehlo.slice %105 [2:3, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %132 = stablehlo.reshape %131 : (tensor<1x128xf32>) -> tensor<128xf32>
      %133 = stablehlo.broadcast_in_dim %132, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %134 = stablehlo.broadcast_in_dim %133, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %135 = stablehlo.multiply %130, %134 : tensor<128x128xf32>
      %136 = stablehlo.add %129, %135 : tensor<128x128xf32>
      %137 = func.call @_roll_static_6(%114) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %138 = stablehlo.slice %105 [3:4, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %139 = stablehlo.reshape %138 : (tensor<1x128xf32>) -> tensor<128xf32>
      %140 = stablehlo.broadcast_in_dim %139, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %141 = stablehlo.broadcast_in_dim %140, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %142 = stablehlo.multiply %137, %141 : tensor<128x128xf32>
      %143 = stablehlo.add %136, %142 : tensor<128x128xf32>
      %144 = func.call @_roll_static_7(%114) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %145 = stablehlo.slice %105 [4:5, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %146 = stablehlo.reshape %145 : (tensor<1x128xf32>) -> tensor<128xf32>
      %147 = stablehlo.broadcast_in_dim %146, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %148 = stablehlo.broadcast_in_dim %147, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %149 = stablehlo.multiply %144, %148 : tensor<128x128xf32>
      %150 = stablehlo.add %143, %149 : tensor<128x128xf32>
      %151 = func.call @_roll_static_8(%114) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %152 = stablehlo.slice %105 [5:6, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %153 = stablehlo.reshape %152 : (tensor<1x128xf32>) -> tensor<128xf32>
      %154 = stablehlo.broadcast_in_dim %153, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %155 = stablehlo.broadcast_in_dim %154, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %156 = stablehlo.multiply %151, %155 : tensor<128x128xf32>
      %157 = stablehlo.add %150, %156 : tensor<128x128xf32>
      %cst_43 = stablehlo.constant dense<0.0787401571> : tensor<f32>
      %158:3 = func.call @solve_poisson(%157, %iterArg_3, %cst_43) : (tensor<128x128xf32>, tensor<65xf32>, tensor<f32>) -> (tensor<128xf32>, tensor<128xf32>, tensor<128xf32>)
      %cst_44 = stablehlo.constant dense<5.000000e-02> : tensor<f32>
      %159 = stablehlo.broadcast_in_dim %cst_44, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %160 = stablehlo.multiply %158#0, %159 : tensor<128xf32>
      %cst_45 = stablehlo.constant dense<0.0787401571> : tensor<f32>
      %161 = stablehlo.broadcast_in_dim %cst_45, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %162 = stablehlo.divide %160, %161 : tensor<128xf32>
      %163 = stablehlo.floor %162 : tensor<128xf32>
      %164 = stablehlo.subtract %162, %163 : tensor<128xf32>
      %165 = stablehlo.convert %163 : (tensor<128xf32>) -> tensor<128xi32>
      %166 = stablehlo.multiply %164, %164 : tensor<128xf32>
      %167 = stablehlo.multiply %166, %164 : tensor<128xf32>
      %168 = stablehlo.multiply %167, %164 : tensor<128xf32>
      %169 = stablehlo.multiply %168, %164 : tensor<128xf32>
      %cst_46 = stablehlo.constant dense<2.000000e+01> : tensor<f32>
      %170 = stablehlo.broadcast_in_dim %cst_46, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %171 = stablehlo.divide %164, %170 : tensor<128xf32>
      %cst_47 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %172 = stablehlo.broadcast_in_dim %cst_47, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %173 = stablehlo.divide %166, %172 : tensor<128xf32>
      %174 = stablehlo.subtract %171, %173 : tensor<128xf32>
      %cst_48 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %175 = stablehlo.broadcast_in_dim %cst_48, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %176 = stablehlo.divide %167, %175 : tensor<128xf32>
      %177 = stablehlo.subtract %174, %176 : tensor<128xf32>
      %cst_49 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %178 = stablehlo.broadcast_in_dim %cst_49, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %179 = stablehlo.divide %168, %178 : tensor<128xf32>
      %180 = stablehlo.add %177, %179 : tensor<128xf32>
      %cst_50 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %181 = stablehlo.broadcast_in_dim %cst_50, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %182 = stablehlo.divide %169, %181 : tensor<128xf32>
      %183 = stablehlo.subtract %180, %182 : tensor<128xf32>
      %cst_51 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %184 = stablehlo.broadcast_in_dim %cst_51, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %185 = stablehlo.divide %164, %184 : tensor<128xf32>
      %186 = stablehlo.negate %185 : tensor<128xf32>
      %cst_52 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %187 = stablehlo.broadcast_in_dim %cst_52, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %188 = stablehlo.multiply %187, %166 : tensor<128xf32>
      %cst_53 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %189 = stablehlo.broadcast_in_dim %cst_53, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %190 = stablehlo.divide %188, %189 : tensor<128xf32>
      %191 = stablehlo.add %186, %190 : tensor<128xf32>
      %cst_54 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %192 = stablehlo.broadcast_in_dim %cst_54, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %193 = stablehlo.divide %167, %192 : tensor<128xf32>
      %194 = stablehlo.subtract %191, %193 : tensor<128xf32>
      %cst_55 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %195 = stablehlo.broadcast_in_dim %cst_55, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %196 = stablehlo.divide %168, %195 : tensor<128xf32>
      %197 = stablehlo.subtract %194, %196 : tensor<128xf32>
      %cst_56 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %198 = stablehlo.broadcast_in_dim %cst_56, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %199 = stablehlo.divide %169, %198 : tensor<128xf32>
      %200 = stablehlo.add %197, %199 : tensor<128xf32>
      %cst_57 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %201 = stablehlo.broadcast_in_dim %cst_57, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %202 = stablehlo.divide %164, %201 : tensor<128xf32>
      %cst_58 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
      %203 = stablehlo.broadcast_in_dim %cst_58, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %204 = stablehlo.subtract %203, %202 : tensor<128xf32>
      %cst_59 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %205 = stablehlo.broadcast_in_dim %cst_59, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %206 = stablehlo.multiply %205, %166 : tensor<128xf32>
      %cst_60 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %207 = stablehlo.broadcast_in_dim %cst_60, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %208 = stablehlo.divide %206, %207 : tensor<128xf32>
      %209 = stablehlo.subtract %204, %208 : tensor<128xf32>
      %cst_61 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %210 = stablehlo.broadcast_in_dim %cst_61, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %211 = stablehlo.multiply %210, %167 : tensor<128xf32>
      %cst_62 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %212 = stablehlo.broadcast_in_dim %cst_62, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %213 = stablehlo.divide %211, %212 : tensor<128xf32>
      %214 = stablehlo.add %209, %213 : tensor<128xf32>
      %cst_63 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %215 = stablehlo.broadcast_in_dim %cst_63, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %216 = stablehlo.divide %168, %215 : tensor<128xf32>
      %217 = stablehlo.add %214, %216 : tensor<128xf32>
      %cst_64 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %218 = stablehlo.broadcast_in_dim %cst_64, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %219 = stablehlo.divide %169, %218 : tensor<128xf32>
      %220 = stablehlo.subtract %217, %219 : tensor<128xf32>
      %cst_65 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %221 = stablehlo.broadcast_in_dim %cst_65, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %222 = stablehlo.multiply %221, %166 : tensor<128xf32>
      %cst_66 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %223 = stablehlo.broadcast_in_dim %cst_66, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %224 = stablehlo.divide %222, %223 : tensor<128xf32>
      %225 = stablehlo.add %164, %224 : tensor<128xf32>
      %cst_67 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %226 = stablehlo.broadcast_in_dim %cst_67, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %227 = stablehlo.multiply %226, %167 : tensor<128xf32>
      %cst_68 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %228 = stablehlo.broadcast_in_dim %cst_68, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %229 = stablehlo.divide %227, %228 : tensor<128xf32>
      %230 = stablehlo.subtract %225, %229 : tensor<128xf32>
      %cst_69 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %231 = stablehlo.broadcast_in_dim %cst_69, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %232 = stablehlo.divide %168, %231 : tensor<128xf32>
      %233 = stablehlo.subtract %230, %232 : tensor<128xf32>
      %cst_70 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %234 = stablehlo.broadcast_in_dim %cst_70, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %235 = stablehlo.divide %169, %234 : tensor<128xf32>
      %236 = stablehlo.add %233, %235 : tensor<128xf32>
      %cst_71 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %237 = stablehlo.broadcast_in_dim %cst_71, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %238 = stablehlo.divide %164, %237 : tensor<128xf32>
      %239 = stablehlo.negate %238 : tensor<128xf32>
      %cst_72 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %240 = stablehlo.broadcast_in_dim %cst_72, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %241 = stablehlo.divide %166, %240 : tensor<128xf32>
      %242 = stablehlo.subtract %239, %241 : tensor<128xf32>
      %cst_73 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %243 = stablehlo.broadcast_in_dim %cst_73, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %244 = stablehlo.multiply %243, %167 : tensor<128xf32>
      %cst_74 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %245 = stablehlo.broadcast_in_dim %cst_74, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %246 = stablehlo.divide %244, %245 : tensor<128xf32>
      %247 = stablehlo.add %242, %246 : tensor<128xf32>
      %cst_75 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %248 = stablehlo.broadcast_in_dim %cst_75, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %249 = stablehlo.divide %168, %248 : tensor<128xf32>
      %250 = stablehlo.add %247, %249 : tensor<128xf32>
      %cst_76 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %251 = stablehlo.broadcast_in_dim %cst_76, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %252 = stablehlo.divide %169, %251 : tensor<128xf32>
      %253 = stablehlo.subtract %250, %252 : tensor<128xf32>
      %cst_77 = stablehlo.constant dense<3.000000e+01> : tensor<f32>
      %254 = stablehlo.broadcast_in_dim %cst_77, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %255 = stablehlo.divide %164, %254 : tensor<128xf32>
      %cst_78 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %256 = stablehlo.broadcast_in_dim %cst_78, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %257 = stablehlo.divide %167, %256 : tensor<128xf32>
      %258 = stablehlo.subtract %255, %257 : tensor<128xf32>
      %cst_79 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %259 = stablehlo.broadcast_in_dim %cst_79, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %260 = stablehlo.divide %169, %259 : tensor<128xf32>
      %261 = stablehlo.add %258, %260 : tensor<128xf32>
      %262 = stablehlo.broadcast_in_dim %183, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %263 = stablehlo.broadcast_in_dim %200, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %264 = stablehlo.broadcast_in_dim %220, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %265 = stablehlo.broadcast_in_dim %236, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %266 = stablehlo.broadcast_in_dim %253, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %267 = stablehlo.broadcast_in_dim %261, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %268 = stablehlo.concatenate %262, %263, %264, %265, %266, %267, dim = 0 : (tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>) -> tensor<6x128xf32>
      %cst_80 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %269 = stablehlo.broadcast_in_dim %cst_80, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %c_81 = stablehlo.constant dense<-1> : tensor<i32>
      %270 = stablehlo.broadcast_in_dim %c_81, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %271 = stablehlo.compare EQ, %165, %270, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %272 = stablehlo.slice %268 [0:1, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %273 = stablehlo.reshape %272 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_82 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %274 = func.call @_where(%271, %273, %cst_82) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %275 = stablehlo.add %269, %274 : tensor<128xf32>
      %c_83 = stablehlo.constant dense<-2> : tensor<i32>
      %276 = stablehlo.broadcast_in_dim %c_83, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %277 = stablehlo.compare EQ, %165, %276, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %278 = stablehlo.slice %268 [1:2, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %279 = stablehlo.reshape %278 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_84 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %280 = func.call @_where(%277, %279, %cst_84) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %281 = stablehlo.add %275, %280 : tensor<128xf32>
      %c_85 = stablehlo.constant dense<-3> : tensor<i32>
      %282 = stablehlo.broadcast_in_dim %c_85, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %283 = stablehlo.compare EQ, %165, %282, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %284 = stablehlo.slice %268 [2:3, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %285 = stablehlo.reshape %284 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_86 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %286 = func.call @_where(%283, %285, %cst_86) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %287 = stablehlo.add %281, %286 : tensor<128xf32>
      %c_87 = stablehlo.constant dense<-4> : tensor<i32>
      %288 = stablehlo.broadcast_in_dim %c_87, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %289 = stablehlo.compare EQ, %165, %288, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %290 = stablehlo.slice %268 [3:4, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %291 = stablehlo.reshape %290 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_88 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %292 = func.call @_where(%289, %291, %cst_88) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %293 = stablehlo.add %287, %292 : tensor<128xf32>
      %c_89 = stablehlo.constant dense<-5> : tensor<i32>
      %294 = stablehlo.broadcast_in_dim %c_89, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %295 = stablehlo.compare EQ, %165, %294, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %296 = stablehlo.slice %268 [4:5, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %297 = stablehlo.reshape %296 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_90 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %298 = func.call @_where(%295, %297, %cst_90) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %299 = stablehlo.add %293, %298 : tensor<128xf32>
      %c_91 = stablehlo.constant dense<-6> : tensor<i32>
      %300 = stablehlo.broadcast_in_dim %c_91, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %301 = stablehlo.compare EQ, %165, %300, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %302 = stablehlo.slice %268 [5:6, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %303 = stablehlo.reshape %302 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_92 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %304 = func.call @_where(%301, %303, %cst_92) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %305 = stablehlo.add %299, %304 : tensor<128xf32>
      %cst_93 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %306 = stablehlo.broadcast_in_dim %cst_93, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %c_94 = stablehlo.constant dense<0> : tensor<i32>
      %307 = stablehlo.broadcast_in_dim %c_94, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %308 = stablehlo.compare EQ, %165, %307, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %309 = stablehlo.slice %268 [0:1, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %310 = stablehlo.reshape %309 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_95 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %311 = func.call @_where(%308, %310, %cst_95) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %312 = stablehlo.add %306, %311 : tensor<128xf32>
      %c_96 = stablehlo.constant dense<-1> : tensor<i32>
      %313 = stablehlo.broadcast_in_dim %c_96, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %314 = stablehlo.compare EQ, %165, %313, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %315 = stablehlo.slice %268 [1:2, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %316 = stablehlo.reshape %315 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_97 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %317 = func.call @_where(%314, %316, %cst_97) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %318 = stablehlo.add %312, %317 : tensor<128xf32>
      %c_98 = stablehlo.constant dense<-2> : tensor<i32>
      %319 = stablehlo.broadcast_in_dim %c_98, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %320 = stablehlo.compare EQ, %165, %319, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %321 = stablehlo.slice %268 [2:3, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %322 = stablehlo.reshape %321 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_99 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %323 = func.call @_where(%320, %322, %cst_99) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %324 = stablehlo.add %318, %323 : tensor<128xf32>
      %c_100 = stablehlo.constant dense<-3> : tensor<i32>
      %325 = stablehlo.broadcast_in_dim %c_100, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %326 = stablehlo.compare EQ, %165, %325, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %327 = stablehlo.slice %268 [3:4, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %328 = stablehlo.reshape %327 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_101 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %329 = func.call @_where(%326, %328, %cst_101) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %330 = stablehlo.add %324, %329 : tensor<128xf32>
      %c_102 = stablehlo.constant dense<-4> : tensor<i32>
      %331 = stablehlo.broadcast_in_dim %c_102, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %332 = stablehlo.compare EQ, %165, %331, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %333 = stablehlo.slice %268 [4:5, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %334 = stablehlo.reshape %333 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_103 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %335 = func.call @_where(%332, %334, %cst_103) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %336 = stablehlo.add %330, %335 : tensor<128xf32>
      %c_104 = stablehlo.constant dense<-5> : tensor<i32>
      %337 = stablehlo.broadcast_in_dim %c_104, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %338 = stablehlo.compare EQ, %165, %337, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %339 = stablehlo.slice %268 [5:6, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %340 = stablehlo.reshape %339 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_105 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %341 = func.call @_where(%338, %340, %cst_105) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %342 = stablehlo.add %336, %341 : tensor<128xf32>
      %cst_106 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %343 = stablehlo.broadcast_in_dim %cst_106, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %c_107 = stablehlo.constant dense<1> : tensor<i32>
      %344 = stablehlo.broadcast_in_dim %c_107, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %345 = stablehlo.compare EQ, %165, %344, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %346 = stablehlo.slice %268 [0:1, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %347 = stablehlo.reshape %346 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_108 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %348 = func.call @_where(%345, %347, %cst_108) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %349 = stablehlo.add %343, %348 : tensor<128xf32>
      %c_109 = stablehlo.constant dense<0> : tensor<i32>
      %350 = stablehlo.broadcast_in_dim %c_109, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %351 = stablehlo.compare EQ, %165, %350, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %352 = stablehlo.slice %268 [1:2, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %353 = stablehlo.reshape %352 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_110 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %354 = func.call @_where(%351, %353, %cst_110) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %355 = stablehlo.add %349, %354 : tensor<128xf32>
      %c_111 = stablehlo.constant dense<-1> : tensor<i32>
      %356 = stablehlo.broadcast_in_dim %c_111, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %357 = stablehlo.compare EQ, %165, %356, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %358 = stablehlo.slice %268 [2:3, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %359 = stablehlo.reshape %358 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_112 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %360 = func.call @_where(%357, %359, %cst_112) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %361 = stablehlo.add %355, %360 : tensor<128xf32>
      %c_113 = stablehlo.constant dense<-2> : tensor<i32>
      %362 = stablehlo.broadcast_in_dim %c_113, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %363 = stablehlo.compare EQ, %165, %362, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %364 = stablehlo.slice %268 [3:4, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %365 = stablehlo.reshape %364 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_114 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %366 = func.call @_where(%363, %365, %cst_114) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %367 = stablehlo.add %361, %366 : tensor<128xf32>
      %c_115 = stablehlo.constant dense<-3> : tensor<i32>
      %368 = stablehlo.broadcast_in_dim %c_115, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %369 = stablehlo.compare EQ, %165, %368, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %370 = stablehlo.slice %268 [4:5, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %371 = stablehlo.reshape %370 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_116 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %372 = func.call @_where(%369, %371, %cst_116) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %373 = stablehlo.add %367, %372 : tensor<128xf32>
      %c_117 = stablehlo.constant dense<-4> : tensor<i32>
      %374 = stablehlo.broadcast_in_dim %c_117, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %375 = stablehlo.compare EQ, %165, %374, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %376 = stablehlo.slice %268 [5:6, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %377 = stablehlo.reshape %376 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_118 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %378 = func.call @_where(%375, %377, %cst_118) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %379 = stablehlo.add %373, %378 : tensor<128xf32>
      %cst_119 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %380 = stablehlo.broadcast_in_dim %cst_119, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %c_120 = stablehlo.constant dense<2> : tensor<i32>
      %381 = stablehlo.broadcast_in_dim %c_120, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %382 = stablehlo.compare EQ, %165, %381, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %383 = stablehlo.slice %268 [0:1, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %384 = stablehlo.reshape %383 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_121 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %385 = func.call @_where(%382, %384, %cst_121) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %386 = stablehlo.add %380, %385 : tensor<128xf32>
      %c_122 = stablehlo.constant dense<1> : tensor<i32>
      %387 = stablehlo.broadcast_in_dim %c_122, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %388 = stablehlo.compare EQ, %165, %387, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %389 = stablehlo.slice %268 [1:2, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %390 = stablehlo.reshape %389 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_123 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %391 = func.call @_where(%388, %390, %cst_123) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %392 = stablehlo.add %386, %391 : tensor<128xf32>
      %c_124 = stablehlo.constant dense<0> : tensor<i32>
      %393 = stablehlo.broadcast_in_dim %c_124, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %394 = stablehlo.compare EQ, %165, %393, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %395 = stablehlo.slice %268 [2:3, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %396 = stablehlo.reshape %395 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_125 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %397 = func.call @_where(%394, %396, %cst_125) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %398 = stablehlo.add %392, %397 : tensor<128xf32>
      %c_126 = stablehlo.constant dense<-1> : tensor<i32>
      %399 = stablehlo.broadcast_in_dim %c_126, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %400 = stablehlo.compare EQ, %165, %399, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %401 = stablehlo.slice %268 [3:4, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %402 = stablehlo.reshape %401 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_127 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %403 = func.call @_where(%400, %402, %cst_127) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %404 = stablehlo.add %398, %403 : tensor<128xf32>
      %c_128 = stablehlo.constant dense<-2> : tensor<i32>
      %405 = stablehlo.broadcast_in_dim %c_128, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %406 = stablehlo.compare EQ, %165, %405, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %407 = stablehlo.slice %268 [4:5, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %408 = stablehlo.reshape %407 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_129 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %409 = func.call @_where(%406, %408, %cst_129) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %410 = stablehlo.add %404, %409 : tensor<128xf32>
      %c_130 = stablehlo.constant dense<-3> : tensor<i32>
      %411 = stablehlo.broadcast_in_dim %c_130, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %412 = stablehlo.compare EQ, %165, %411, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %413 = stablehlo.slice %268 [5:6, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %414 = stablehlo.reshape %413 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_131 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %415 = func.call @_where(%412, %414, %cst_131) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %416 = stablehlo.add %410, %415 : tensor<128xf32>
      %cst_132 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %417 = stablehlo.broadcast_in_dim %cst_132, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %c_133 = stablehlo.constant dense<3> : tensor<i32>
      %418 = stablehlo.broadcast_in_dim %c_133, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %419 = stablehlo.compare EQ, %165, %418, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %420 = stablehlo.slice %268 [0:1, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %421 = stablehlo.reshape %420 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_134 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %422 = func.call @_where(%419, %421, %cst_134) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %423 = stablehlo.add %417, %422 : tensor<128xf32>
      %c_135 = stablehlo.constant dense<2> : tensor<i32>
      %424 = stablehlo.broadcast_in_dim %c_135, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %425 = stablehlo.compare EQ, %165, %424, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %426 = stablehlo.slice %268 [1:2, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %427 = stablehlo.reshape %426 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_136 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %428 = func.call @_where(%425, %427, %cst_136) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %429 = stablehlo.add %423, %428 : tensor<128xf32>
      %c_137 = stablehlo.constant dense<1> : tensor<i32>
      %430 = stablehlo.broadcast_in_dim %c_137, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %431 = stablehlo.compare EQ, %165, %430, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %432 = stablehlo.slice %268 [2:3, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %433 = stablehlo.reshape %432 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_138 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %434 = func.call @_where(%431, %433, %cst_138) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %435 = stablehlo.add %429, %434 : tensor<128xf32>
      %c_139 = stablehlo.constant dense<0> : tensor<i32>
      %436 = stablehlo.broadcast_in_dim %c_139, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %437 = stablehlo.compare EQ, %165, %436, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %438 = stablehlo.slice %268 [3:4, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %439 = stablehlo.reshape %438 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_140 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %440 = func.call @_where(%437, %439, %cst_140) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %441 = stablehlo.add %435, %440 : tensor<128xf32>
      %c_141 = stablehlo.constant dense<-1> : tensor<i32>
      %442 = stablehlo.broadcast_in_dim %c_141, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %443 = stablehlo.compare EQ, %165, %442, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %444 = stablehlo.slice %268 [4:5, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %445 = stablehlo.reshape %444 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_142 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %446 = func.call @_where(%443, %445, %cst_142) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %447 = stablehlo.add %441, %446 : tensor<128xf32>
      %c_143 = stablehlo.constant dense<-2> : tensor<i32>
      %448 = stablehlo.broadcast_in_dim %c_143, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %449 = stablehlo.compare EQ, %165, %448, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %450 = stablehlo.slice %268 [5:6, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %451 = stablehlo.reshape %450 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_144 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %452 = func.call @_where(%449, %451, %cst_144) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %453 = stablehlo.add %447, %452 : tensor<128xf32>
      %cst_145 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %454 = stablehlo.broadcast_in_dim %cst_145, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %c_146 = stablehlo.constant dense<4> : tensor<i32>
      %455 = stablehlo.broadcast_in_dim %c_146, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %456 = stablehlo.compare EQ, %165, %455, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %457 = stablehlo.slice %268 [0:1, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %458 = stablehlo.reshape %457 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_147 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %459 = func.call @_where(%456, %458, %cst_147) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %460 = stablehlo.add %454, %459 : tensor<128xf32>
      %c_148 = stablehlo.constant dense<3> : tensor<i32>
      %461 = stablehlo.broadcast_in_dim %c_148, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %462 = stablehlo.compare EQ, %165, %461, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %463 = stablehlo.slice %268 [1:2, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %464 = stablehlo.reshape %463 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_149 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %465 = func.call @_where(%462, %464, %cst_149) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %466 = stablehlo.add %460, %465 : tensor<128xf32>
      %c_150 = stablehlo.constant dense<2> : tensor<i32>
      %467 = stablehlo.broadcast_in_dim %c_150, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %468 = stablehlo.compare EQ, %165, %467, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %469 = stablehlo.slice %268 [2:3, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %470 = stablehlo.reshape %469 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_151 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %471 = func.call @_where(%468, %470, %cst_151) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %472 = stablehlo.add %466, %471 : tensor<128xf32>
      %c_152 = stablehlo.constant dense<1> : tensor<i32>
      %473 = stablehlo.broadcast_in_dim %c_152, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %474 = stablehlo.compare EQ, %165, %473, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %475 = stablehlo.slice %268 [3:4, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %476 = stablehlo.reshape %475 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_153 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %477 = func.call @_where(%474, %476, %cst_153) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %478 = stablehlo.add %472, %477 : tensor<128xf32>
      %c_154 = stablehlo.constant dense<0> : tensor<i32>
      %479 = stablehlo.broadcast_in_dim %c_154, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %480 = stablehlo.compare EQ, %165, %479, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %481 = stablehlo.slice %268 [4:5, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %482 = stablehlo.reshape %481 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_155 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %483 = func.call @_where(%480, %482, %cst_155) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %484 = stablehlo.add %478, %483 : tensor<128xf32>
      %c_156 = stablehlo.constant dense<-1> : tensor<i32>
      %485 = stablehlo.broadcast_in_dim %c_156, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %486 = stablehlo.compare EQ, %165, %485, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %487 = stablehlo.slice %268 [5:6, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %488 = stablehlo.reshape %487 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_157 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %489 = func.call @_where(%486, %488, %cst_157) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %490 = stablehlo.add %484, %489 : tensor<128xf32>
      %cst_158 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %491 = stablehlo.broadcast_in_dim %cst_158, dims = [] : (tensor<f32>) -> tensor<128xf32>
      %c_159 = stablehlo.constant dense<5> : tensor<i32>
      %492 = stablehlo.broadcast_in_dim %c_159, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %493 = stablehlo.compare EQ, %165, %492, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %494 = stablehlo.slice %268 [0:1, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %495 = stablehlo.reshape %494 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_160 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %496 = func.call @_where(%493, %495, %cst_160) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %497 = stablehlo.add %491, %496 : tensor<128xf32>
      %c_161 = stablehlo.constant dense<4> : tensor<i32>
      %498 = stablehlo.broadcast_in_dim %c_161, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %499 = stablehlo.compare EQ, %165, %498, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %500 = stablehlo.slice %268 [1:2, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %501 = stablehlo.reshape %500 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_162 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %502 = func.call @_where(%499, %501, %cst_162) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %503 = stablehlo.add %497, %502 : tensor<128xf32>
      %c_163 = stablehlo.constant dense<3> : tensor<i32>
      %504 = stablehlo.broadcast_in_dim %c_163, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %505 = stablehlo.compare EQ, %165, %504, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %506 = stablehlo.slice %268 [2:3, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %507 = stablehlo.reshape %506 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_164 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %508 = func.call @_where(%505, %507, %cst_164) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %509 = stablehlo.add %503, %508 : tensor<128xf32>
      %c_165 = stablehlo.constant dense<2> : tensor<i32>
      %510 = stablehlo.broadcast_in_dim %c_165, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %511 = stablehlo.compare EQ, %165, %510, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %512 = stablehlo.slice %268 [3:4, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %513 = stablehlo.reshape %512 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_166 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %514 = func.call @_where(%511, %513, %cst_166) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %515 = stablehlo.add %509, %514 : tensor<128xf32>
      %c_167 = stablehlo.constant dense<1> : tensor<i32>
      %516 = stablehlo.broadcast_in_dim %c_167, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %517 = stablehlo.compare EQ, %165, %516, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %518 = stablehlo.slice %268 [4:5, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %519 = stablehlo.reshape %518 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_168 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %520 = func.call @_where(%517, %519, %cst_168) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %521 = stablehlo.add %515, %520 : tensor<128xf32>
      %c_169 = stablehlo.constant dense<0> : tensor<i32>
      %522 = stablehlo.broadcast_in_dim %c_169, dims = [] : (tensor<i32>) -> tensor<128xi32>
      %523 = stablehlo.compare EQ, %165, %522, SIGNED : (tensor<128xi32>, tensor<128xi32>) -> tensor<128xi1>
      %524 = stablehlo.slice %268 [5:6, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %525 = stablehlo.reshape %524 : (tensor<1x128xf32>) -> tensor<128xf32>
      %cst_170 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %526 = func.call @_where(%523, %525, %cst_170) : (tensor<128xi1>, tensor<128xf32>, tensor<f32>) -> tensor<128xf32>
      %527 = stablehlo.add %521, %526 : tensor<128xf32>
      %528 = stablehlo.broadcast_in_dim %305, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %529 = stablehlo.broadcast_in_dim %342, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %530 = stablehlo.broadcast_in_dim %379, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %531 = stablehlo.broadcast_in_dim %416, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %532 = stablehlo.broadcast_in_dim %453, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %533 = stablehlo.broadcast_in_dim %490, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %534 = stablehlo.broadcast_in_dim %527, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %535 = stablehlo.concatenate %528, %529, %530, %531, %532, %533, %534, dim = 0 : (tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>, tensor<1x128xf32>) -> tensor<7x128xf32>
      %c_171 = stablehlo.constant dense<0> : tensor<i32>
      %536 = func.call @_pad(%157, %c_171) : (tensor<128x128xf32>, tensor<i32>) -> tensor<128x134xf32>
      %cst_172 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %537 = stablehlo.broadcast_in_dim %cst_172, dims = [] : (tensor<f32>) -> tensor<128x128xf32>
      %538 = stablehlo.slice %535 [0:1, 0:128] : (tensor<7x128xf32>) -> tensor<1x128xf32>
      %539 = stablehlo.reshape %538 : (tensor<1x128xf32>) -> tensor<128xf32>
      %540 = stablehlo.broadcast_in_dim %539, dims = [0] : (tensor<128xf32>) -> tensor<128x1xf32>
      %541 = stablehlo.slice %536 [0:128, 6:134] : (tensor<128x134xf32>) -> tensor<128x128xf32>
      %542 = stablehlo.broadcast_in_dim %540, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
      %543 = stablehlo.multiply %542, %541 : tensor<128x128xf32>
      %544 = stablehlo.add %537, %543 : tensor<128x128xf32>
      %545 = stablehlo.slice %535 [1:2, 0:128] : (tensor<7x128xf32>) -> tensor<1x128xf32>
      %546 = stablehlo.reshape %545 : (tensor<1x128xf32>) -> tensor<128xf32>
      %547 = stablehlo.broadcast_in_dim %546, dims = [0] : (tensor<128xf32>) -> tensor<128x1xf32>
      %548 = stablehlo.slice %536 [0:128, 5:133] : (tensor<128x134xf32>) -> tensor<128x128xf32>
      %549 = stablehlo.broadcast_in_dim %547, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
      %550 = stablehlo.multiply %549, %548 : tensor<128x128xf32>
      %551 = stablehlo.add %544, %550 : tensor<128x128xf32>
      %552 = stablehlo.slice %535 [2:3, 0:128] : (tensor<7x128xf32>) -> tensor<1x128xf32>
      %553 = stablehlo.reshape %552 : (tensor<1x128xf32>) -> tensor<128xf32>
      %554 = stablehlo.broadcast_in_dim %553, dims = [0] : (tensor<128xf32>) -> tensor<128x1xf32>
      %555 = stablehlo.slice %536 [0:128, 4:132] : (tensor<128x134xf32>) -> tensor<128x128xf32>
      %556 = stablehlo.broadcast_in_dim %554, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
      %557 = stablehlo.multiply %556, %555 : tensor<128x128xf32>
      %558 = stablehlo.add %551, %557 : tensor<128x128xf32>
      %559 = stablehlo.slice %535 [3:4, 0:128] : (tensor<7x128xf32>) -> tensor<1x128xf32>
      %560 = stablehlo.reshape %559 : (tensor<1x128xf32>) -> tensor<128xf32>
      %561 = stablehlo.broadcast_in_dim %560, dims = [0] : (tensor<128xf32>) -> tensor<128x1xf32>
      %562 = stablehlo.slice %536 [0:128, 3:131] : (tensor<128x134xf32>) -> tensor<128x128xf32>
      %563 = stablehlo.broadcast_in_dim %561, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
      %564 = stablehlo.multiply %563, %562 : tensor<128x128xf32>
      %565 = stablehlo.add %558, %564 : tensor<128x128xf32>
      %566 = stablehlo.slice %535 [4:5, 0:128] : (tensor<7x128xf32>) -> tensor<1x128xf32>
      %567 = stablehlo.reshape %566 : (tensor<1x128xf32>) -> tensor<128xf32>
      %568 = stablehlo.broadcast_in_dim %567, dims = [0] : (tensor<128xf32>) -> tensor<128x1xf32>
      %569 = stablehlo.slice %536 [0:128, 2:130] : (tensor<128x134xf32>) -> tensor<128x128xf32>
      %570 = stablehlo.broadcast_in_dim %568, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
      %571 = stablehlo.multiply %570, %569 : tensor<128x128xf32>
      %572 = stablehlo.add %565, %571 : tensor<128x128xf32>
      %573 = stablehlo.slice %535 [5:6, 0:128] : (tensor<7x128xf32>) -> tensor<1x128xf32>
      %574 = stablehlo.reshape %573 : (tensor<1x128xf32>) -> tensor<128xf32>
      %575 = stablehlo.broadcast_in_dim %574, dims = [0] : (tensor<128xf32>) -> tensor<128x1xf32>
      %576 = stablehlo.slice %536 [0:128, 1:129] : (tensor<128x134xf32>) -> tensor<128x128xf32>
      %577 = stablehlo.broadcast_in_dim %575, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
      %578 = stablehlo.multiply %577, %576 : tensor<128x128xf32>
      %579 = stablehlo.add %572, %578 : tensor<128x128xf32>
      %580 = stablehlo.slice %535 [6:7, 0:128] : (tensor<7x128xf32>) -> tensor<1x128xf32>
      %581 = stablehlo.reshape %580 : (tensor<1x128xf32>) -> tensor<128xf32>
      %582 = stablehlo.broadcast_in_dim %581, dims = [0] : (tensor<128xf32>) -> tensor<128x1xf32>
      %583 = stablehlo.slice %536 [0:128, 0:128] : (tensor<128x134xf32>) -> tensor<128x128xf32>
      %584 = stablehlo.broadcast_in_dim %582, dims = [0, 1] : (tensor<128x1xf32>) -> tensor<128x128xf32>
      %585 = stablehlo.multiply %584, %583 : tensor<128x128xf32>
      %586 = stablehlo.add %579, %585 : tensor<128x128xf32>
      %587 = stablehlo.slice %586 [0:128, 0:14] : (tensor<128x128xf32>) -> tensor<128x14xf32>
      %588 = func.call @_roll_static(%587) : (tensor<128x14xf32>) -> tensor<128x14xf32>
      %589 = stablehlo.slice %586 [0:128, 14:64] : (tensor<128x128xf32>) -> tensor<128x50xf32>
      %590 = func.call @_roll_static_0(%589) : (tensor<128x50xf32>) -> tensor<128x50xf32>
      %591 = stablehlo.slice %586 [0:128, 64:114] : (tensor<128x128xf32>) -> tensor<128x50xf32>
      %592 = func.call @_roll_static_1(%591) : (tensor<128x50xf32>) -> tensor<128x50xf32>
      %593 = stablehlo.slice %586 [0:128, 114:128] : (tensor<128x128xf32>) -> tensor<128x14xf32>
      %594 = func.call @_roll_static_2(%593) : (tensor<128x14xf32>) -> tensor<128x14xf32>
      %595 = stablehlo.concatenate %588, %590, %592, %594, dim = 1 : (tensor<128x14xf32>, tensor<128x50xf32>, tensor<128x50xf32>, tensor<128x14xf32>) -> tensor<128x128xf32>
      %cst_173 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %596 = stablehlo.broadcast_in_dim %cst_173, dims = [] : (tensor<f32>) -> tensor<128x128xf32>
      %597 = func.call @_roll_static_3(%595) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %598 = stablehlo.slice %105 [0:1, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %599 = stablehlo.reshape %598 : (tensor<1x128xf32>) -> tensor<128xf32>
      %600 = stablehlo.broadcast_in_dim %599, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %601 = stablehlo.broadcast_in_dim %600, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %602 = stablehlo.multiply %597, %601 : tensor<128x128xf32>
      %603 = stablehlo.add %596, %602 : tensor<128x128xf32>
      %604 = func.call @_roll_static_4(%595) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %605 = stablehlo.slice %105 [1:2, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %606 = stablehlo.reshape %605 : (tensor<1x128xf32>) -> tensor<128xf32>
      %607 = stablehlo.broadcast_in_dim %606, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %608 = stablehlo.broadcast_in_dim %607, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %609 = stablehlo.multiply %604, %608 : tensor<128x128xf32>
      %610 = stablehlo.add %603, %609 : tensor<128x128xf32>
      %611 = func.call @_roll_static_5(%595) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %612 = stablehlo.slice %105 [2:3, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %613 = stablehlo.reshape %612 : (tensor<1x128xf32>) -> tensor<128xf32>
      %614 = stablehlo.broadcast_in_dim %613, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %615 = stablehlo.broadcast_in_dim %614, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %616 = stablehlo.multiply %611, %615 : tensor<128x128xf32>
      %617 = stablehlo.add %610, %616 : tensor<128x128xf32>
      %618 = func.call @_roll_static_6(%595) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %619 = stablehlo.slice %105 [3:4, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %620 = stablehlo.reshape %619 : (tensor<1x128xf32>) -> tensor<128xf32>
      %621 = stablehlo.broadcast_in_dim %620, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %622 = stablehlo.broadcast_in_dim %621, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %623 = stablehlo.multiply %618, %622 : tensor<128x128xf32>
      %624 = stablehlo.add %617, %623 : tensor<128x128xf32>
      %625 = func.call @_roll_static_7(%595) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %626 = stablehlo.slice %105 [4:5, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %627 = stablehlo.reshape %626 : (tensor<1x128xf32>) -> tensor<128xf32>
      %628 = stablehlo.broadcast_in_dim %627, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %629 = stablehlo.broadcast_in_dim %628, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %630 = stablehlo.multiply %625, %629 : tensor<128x128xf32>
      %631 = stablehlo.add %624, %630 : tensor<128x128xf32>
      %632 = func.call @_roll_static_8(%595) : (tensor<128x128xf32>) -> tensor<128x128xf32>
      %633 = stablehlo.slice %105 [5:6, 0:128] : (tensor<6x128xf32>) -> tensor<1x128xf32>
      %634 = stablehlo.reshape %633 : (tensor<1x128xf32>) -> tensor<128xf32>
      %635 = stablehlo.broadcast_in_dim %634, dims = [1] : (tensor<128xf32>) -> tensor<1x128xf32>
      %636 = stablehlo.broadcast_in_dim %635, dims = [0, 1] : (tensor<1x128xf32>) -> tensor<128x128xf32>
      %637 = stablehlo.multiply %632, %636 : tensor<128x128xf32>
      %638 = stablehlo.add %631, %637 : tensor<128x128xf32>
      %c_174 = stablehlo.constant dense<1> : tensor<i32>
      %639 = stablehlo.add %iterArg_4, %c_174 : tensor<i32>
      stablehlo.return %iterArg, %iterArg_3, %639, %638, %158#1, %158#2 : tensor<128xf32>, tensor<65xf32>, tensor<i32>, tensor<128x128xf32>, tensor<128xf32>, tensor<128xf32>
    }
    %cst_1 = stablehlo.constant dense<1.500000e-01> : tensor<f32>
    %1 = stablehlo.add %arg8, %cst_1 : tensor<f32>
    %c_2 = stablehlo.constant dense<3> : tensor<i32>
    %2 = stablehlo.add %arg9, %c_2 : tensor<i32>
    return %arg0, %arg1, %arg2, %arg3, %0#4, %0#5, %0#3, %arg7, %1, %2 : tensor<128xf32>, tensor<128xf32>, tensor<65xf32>, tensor<6xi32>, tensor<128xf32>, tensor<128xf32>, tensor<128x128xf32>, tensor<128xf32>, tensor<f32>, tensor<i32>
  }
  func.func private @_roll_static(%arg0: tensor<128x14xf32>) -> tensor<128x14xf32> {
    %0 = stablehlo.slice %arg0 [2:128, 0:14] : (tensor<128x14xf32>) -> tensor<126x14xf32>
    %1 = stablehlo.slice %arg0 [0:2, 0:14] : (tensor<128x14xf32>) -> tensor<2x14xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<126x14xf32>, tensor<2x14xf32>) -> tensor<128x14xf32>
    return %2 : tensor<128x14xf32>
  }
  func.func private @_roll_static_0(%arg0: tensor<128x50xf32>) -> tensor<128x50xf32> {
    %0 = stablehlo.slice %arg0 [1:128, 0:50] : (tensor<128x50xf32>) -> tensor<127x50xf32>
    %1 = stablehlo.slice %arg0 [0:1, 0:50] : (tensor<128x50xf32>) -> tensor<1x50xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<127x50xf32>, tensor<1x50xf32>) -> tensor<128x50xf32>
    return %2 : tensor<128x50xf32>
  }
  func.func private @_roll_static_1(%arg0: tensor<128x50xf32>) -> tensor<128x50xf32> {
    %0 = stablehlo.slice %arg0 [0:128, 0:50] : (tensor<128x50xf32>) -> tensor<128x50xf32>
    %1 = stablehlo.slice %arg0 [0:0, 0:50] : (tensor<128x50xf32>) -> tensor<0x50xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<128x50xf32>, tensor<0x50xf32>) -> tensor<128x50xf32>
    return %2 : tensor<128x50xf32>
  }
  func.func private @_roll_static_2(%arg0: tensor<128x14xf32>) -> tensor<128x14xf32> {
    %0 = stablehlo.slice %arg0 [127:128, 0:14] : (tensor<128x14xf32>) -> tensor<1x14xf32>
    %1 = stablehlo.slice %arg0 [0:127, 0:14] : (tensor<128x14xf32>) -> tensor<127x14xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<1x14xf32>, tensor<127x14xf32>) -> tensor<128x14xf32>
    return %2 : tensor<128x14xf32>
  }
  func.func private @_roll_static_3(%arg0: tensor<128x128xf32>) -> tensor<128x128xf32> {
    %0 = stablehlo.slice %arg0 [2:128, 0:128] : (tensor<128x128xf32>) -> tensor<126x128xf32>
    %1 = stablehlo.slice %arg0 [0:2, 0:128] : (tensor<128x128xf32>) -> tensor<2x128xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<126x128xf32>, tensor<2x128xf32>) -> tensor<128x128xf32>
    return %2 : tensor<128x128xf32>
  }
  func.func private @_roll_static_4(%arg0: tensor<128x128xf32>) -> tensor<128x128xf32> {
    %0 = stablehlo.slice %arg0 [1:128, 0:128] : (tensor<128x128xf32>) -> tensor<127x128xf32>
    %1 = stablehlo.slice %arg0 [0:1, 0:128] : (tensor<128x128xf32>) -> tensor<1x128xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<127x128xf32>, tensor<1x128xf32>) -> tensor<128x128xf32>
    return %2 : tensor<128x128xf32>
  }
  func.func private @_roll_static_5(%arg0: tensor<128x128xf32>) -> tensor<128x128xf32> {
    %0 = stablehlo.slice %arg0 [0:128, 0:128] : (tensor<128x128xf32>) -> tensor<128x128xf32>
    %1 = stablehlo.slice %arg0 [0:0, 0:128] : (tensor<128x128xf32>) -> tensor<0x128xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<128x128xf32>, tensor<0x128xf32>) -> tensor<128x128xf32>
    return %2 : tensor<128x128xf32>
  }
  func.func private @_roll_static_6(%arg0: tensor<128x128xf32>) -> tensor<128x128xf32> {
    %0 = stablehlo.slice %arg0 [127:128, 0:128] : (tensor<128x128xf32>) -> tensor<1x128xf32>
    %1 = stablehlo.slice %arg0 [0:127, 0:128] : (tensor<128x128xf32>) -> tensor<127x128xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<1x128xf32>, tensor<127x128xf32>) -> tensor<128x128xf32>
    return %2 : tensor<128x128xf32>
  }
  func.func private @_roll_static_7(%arg0: tensor<128x128xf32>) -> tensor<128x128xf32> {
    %0 = stablehlo.slice %arg0 [126:128, 0:128] : (tensor<128x128xf32>) -> tensor<2x128xf32>
    %1 = stablehlo.slice %arg0 [0:126, 0:128] : (tensor<128x128xf32>) -> tensor<126x128xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<2x128xf32>, tensor<126x128xf32>) -> tensor<128x128xf32>
    return %2 : tensor<128x128xf32>
  }
  func.func private @_roll_static_8(%arg0: tensor<128x128xf32>) -> tensor<128x128xf32> {
    %0 = stablehlo.slice %arg0 [125:128, 0:128] : (tensor<128x128xf32>) -> tensor<3x128xf32>
    %1 = stablehlo.slice %arg0 [0:125, 0:128] : (tensor<128x128xf32>) -> tensor<125x128xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<3x128xf32>, tensor<125x128xf32>) -> tensor<128x128xf32>
    return %2 : tensor<128x128xf32>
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
    %11 = call @fft_9(%10) : (tensor<65xcomplex<f32>>) -> tensor<128xf32>
    %12 = stablehlo.multiply %arg1, %arg1 : tensor<65xf32>
    %13 = stablehlo.convert %12 : (tensor<65xf32>) -> tensor<65xcomplex<f32>>
    %14 = stablehlo.multiply %6, %13 : tensor<65xcomplex<f32>>
    %15 = call @fft_9(%14) : (tensor<65xcomplex<f32>>) -> tensor<128xf32>
    return %11, %5, %15 : tensor<128xf32>, tensor<128xf32>, tensor<128xf32>
  }
  func.func private @fft(%arg0: tensor<128xf32>) -> tensor<65xcomplex<f32>> {
    %0 = stablehlo.fft %arg0, type = RFFT, length = [128] : (tensor<128xf32>) -> tensor<65xcomplex<f32>>
    return %0 : tensor<65xcomplex<f32>>
  }
  func.func private @fft_9(%arg0: tensor<65xcomplex<f32>>) -> tensor<128xf32> {
    %0 = stablehlo.fft %arg0, type = IRFFT, length = [128] : (tensor<65xcomplex<f32>>) -> tensor<128xf32>
    return %0 : tensor<128xf32>
  }
  func.func private @_where(%arg0: tensor<128xi1>, %arg1: tensor<128xf32>, %arg2: tensor<f32>) -> tensor<128xf32> {
    %0 = stablehlo.convert %arg2 : tensor<f32>
    %1 = stablehlo.broadcast_in_dim %0, dims = [] : (tensor<f32>) -> tensor<128xf32>
    %2 = stablehlo.select %arg0, %arg1, %1 : tensor<128xi1>, tensor<128xf32>
    return %2 : tensor<128xf32>
  }
  func.func private @_pad(%arg0: tensor<128x128xf32>, %arg1: tensor<i32>) -> tensor<128x134xf32> {
    %0 = stablehlo.convert %arg1 : (tensor<i32>) -> tensor<f32>
    %1 = stablehlo.pad %arg0, %0, low = [0, 3], high = [0, 3], interior = [0, 0] : (tensor<128x128xf32>, tensor<f32>) -> tensor<128x134xf32>
    return %1 : tensor<128x134xf32>
  }
}
