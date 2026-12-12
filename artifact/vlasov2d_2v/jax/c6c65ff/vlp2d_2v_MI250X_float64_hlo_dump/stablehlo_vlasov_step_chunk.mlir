module @jit_run_chunk attributes {mhlo.num_partitions = 1 : i32, mhlo.num_replicas = 1 : i32} {
  func.func public @main(%arg0: tensor<32x32xf64>, %arg1: tensor<32x32xf64>, %arg2: tensor<32x32x32x32xf64>, %arg3: tensor<32x32xf64>, %arg4: tensor<f64>, %arg5: tensor<i64>) -> (tensor<32xf64> {jax.result_info = "result[0][0]"}, tensor<32xf64> {jax.result_info = "result[0][1]"}, tensor<32xf64> {jax.result_info = "result[0][2]"}, tensor<32xf64> {jax.result_info = "result[0][3]"}, tensor<32x1xf64> {jax.result_info = "result[0][4]"}, tensor<1x17xf64> {jax.result_info = "result[0][5]"}, tensor<32x17xf64> {jax.result_info = "result[0][6]"}, tensor<6xi32> {jax.result_info = "result[0][7]"}, tensor<32x32xf64> {jax.result_info = "result[1][0]"}, tensor<32x32xf64> {jax.result_info = "result[1][1]"}, tensor<32x32x32x32xf64> {jax.result_info = "result[2][0]"}, tensor<32x32xf64> {jax.result_info = "result[2][1]"}, tensor<f64> {jax.result_info = "result[3]"}, tensor<i64> {jax.result_info = "result[4]"}) {
    %cst = stablehlo.constant dense<[-5.000000e+00, -4.67741935483871, -4.3548387096774199, -4.0322580645161281, -3.7096774193548385, -3.387096774193548, -3.064516129032258, -2.741935483870968, -2.4193548387096779, -2.0967741935483875, -1.7741935483870974, -1.4516129032258063, -1.129032258064516, -0.80645161290322598, -0.4838709677419355, -0.16129032258064502, 0.16129032258064502, 0.48387096774193505, 0.80645161290322553, 1.129032258064516, 1.4516129032258061, 1.7741935483870965, 2.096774193548387, 2.419354838709677, 2.741935483870968, 3.064516129032258, 3.387096774193548, 3.7096774193548385, 4.0322580645161281, 4.354838709677419, 4.67741935483871, 5.000000e+00]> : tensor<32xf64>
    %c = stablehlo.constant dense<[-2, -1, 0, 1, 2, 3]> : tensor<6xi32>
    %cst_0 = stablehlo.constant dense<[-5.000000e+00, -4.67741935483871, -4.3548387096774199, -4.0322580645161281, -3.7096774193548385, -3.387096774193548, -3.064516129032258, -2.741935483870968, -2.4193548387096779, -2.0967741935483875, -1.7741935483870974, -1.4516129032258063, -1.129032258064516, -0.80645161290322598, -0.4838709677419355, -0.16129032258064502, 0.16129032258064502, 0.48387096774193505, 0.80645161290322553, 1.129032258064516, 1.4516129032258061, 1.7741935483870965, 2.096774193548387, 2.419354838709677, 2.741935483870968, 3.064516129032258, 3.387096774193548, 3.7096774193548385, 4.0322580645161281, 4.354838709677419, 4.67741935483871, 5.000000e+00]> : tensor<32xf64>
    %cst_1 = stablehlo.constant dense<[[0.000000e+00], [5.000000e-01], [1.000000e+00], [1.500000e+00], [2.000000e+00], [2.500000e+00], [3.000000e+00], [3.5000000000000004], [4.000000e+00], [4.500000e+00], [5.000000e+00], [5.500000e+00], [6.000000e+00], [6.4999999999999991], [7.0000000000000009], [7.500000e+00], [-8.000000e+00], [-7.500000e+00], [-7.0000000000000009], [-6.4999999999999991], [-6.000000e+00], [-5.500000e+00], [-5.000000e+00], [-4.500000e+00], [-4.000000e+00], [-3.5000000000000004], [-3.000000e+00], [-2.500000e+00], [-2.000000e+00], [-1.500000e+00], [-1.000000e+00], [-5.000000e-01]]> : tensor<32x1xf64>
    %cst_2 = stablehlo.constant dense<[[0.000000e+00, 5.000000e-01, 1.000000e+00, 1.500000e+00, 2.000000e+00, 2.500000e+00, 3.000000e+00, 3.5000000000000004, 4.000000e+00, 4.500000e+00, 5.000000e+00, 5.500000e+00, 6.000000e+00, 6.4999999999999991, 7.0000000000000009, 7.500000e+00, 8.000000e+00]]> : tensor<1x17xf64>
    %cst_3 = stablehlo.constant dense<"0x00000000000000000000000000001040000000000000F03F1CC7711CC771DC3F000000000000D03F7B14AE47E17AC43F1CC7711CC771BC3F38052FA7E0E5B43F000000000000B03FE0E9D6FCB048A93F7B14AE47E17AA43F909CE66BF5ECA03F1CC7711CC7719C3FDFBEB27A973C983F38052FA7E0E5943FDFBC9A785634923F000000000000903F000000000000104000000000000000409A9999999999E93F9A9999999999D93F1E1E1E1E1E1ECE3F143BB1133BB1C33FD0BAC114F9ACBB3F7914AE47E17AB43F20F8811FF881AF3FFA189C8FC1F9A83FFBD96265F846A43F3BDABC4F71C9A03FF0F8C3018F3F9C3F1A1818181818983F6DAF2587B8CA943F78FB2181B71F923F20E01FE01FE08F3F000000000000F03F9A9999999999E93F000000000000E03F143BB1133BB1D33F9A9999999999C93F967B1A61B9A7C13F9A9999999999B93FC0782BFB1C52B33F1E1E1E1E1E1EAE3F181818181818A83F143BB1133BB1A33FFCA9F1D24D62A03FD0BAC114F9AC9B3FC6ECE00822AD973F7914AE47E17A943F74B83F3BEFE2913F20F8811FF8818F3F1CC7711CC771DC3F9A9999999999D93F143BB1133BB1D33F1CC7711CC771CC3F7B14AE47E17AC43F1E1E1E1E1E1EBE3F176CC1166CC1B63F957B1A61B9A7B13FE0C08103070EAC3F176CC1166CC1A63FA02C814DFBC9A23F20F8811FF8819F3F1B70C51A70C59A3F72810B5CE002973FF913B03F01FB933F121881111881913F028E45F8C7E98E3F000000000000D03F1E1E1E1E1E1ECE3F9A9999999999C93F7B14AE47E17AC43F000000000000C03FFA189C8FC1F9B83F143BB1133BB1B33F1EF8811FF881AF3F9A9999999999A93F15F8E2EA071DA53F967B1A61B9A7A13F8A86F8E3D6E59D3F9A9999999999993F42620177FA23963FC0782BFB1C52933F11F0FE10F0FE903F1E1E1E1E1E1E8E3F7B14AE47E17AC43F143BB1133BB1C33F967B1A61B9A7C13F1E1E1E1E1E1EBE3FFA189C8FC1F9B83F7B14AE47E17AB43F3BDABC4F71C9B03FCEBAC114F9ACAB3F70810B5CE002A73FC1782BFB1C52A33FFCA9F1D24D62A03FE0C08103070E9C3FDDBEB27A973C983F17F8E2EA071D953F11B08812B088923FFCA9F1D24D62903F1A5BFCA32C278D3F1CC7711CC771BC3FD0BAC114F9ACBB3F9A9999999999B93F176CC1166CC1B63F143BB1133BB1B33F3BDABC4F71C9B03F1CC7711CC771AC3F171818181818A83F7B14AE47E17AA43F121881111881A13F1E1E1E1E1E1E9E3F024B7AF9D3169A3F176CC1166CC1963FFD13B03F01FB933F957B1A61B9A7913FB5DBA0AC10638F3FE0C08103070E8C3F38052FA7E0E5B43F7914AE47E17AB43FC0782BFB1C52B33F957B1A61B9A7B13F1EF8811FF881AF3FCEBAC114F9ACAB3F171818181818A83F38052FA7E0E5A43F77FB2181B71FA23F20F8811FF8819F3F8B33DA3D6C7D9B3F181818181818983FEB0FF4480939953FA12C814DFBC9923FC69D25ECE6B7903F8A86F8E3D6E58D3F5E90947FE8DB8A3F000000000000B03F20F8811FF881AF3F1E1E1E1E1E1EAE3FE0C08103070EAC3F9A9999999999A93F70810B5CE002A73F7B14AE47E17AA43F77FB2181B71FA23F000000000000A03FF0F8C3018F3F9C3FFA189C8FC1F9983F40620177FA23963F143BB1133BB1933F9DA28C805394913F1EF8811FF8818F3F86490DD194588C3F9A9999999999893FE0E9D6FCB048A93FFA189C8FC1F9A83F181818181818A83F176CC1166CC1A63F15F8E2EA071DA53FC1782BFB1C52A33F121881111881A13F20F8811FF8819F3FF0F8C3018F3F9C3FE0E9D6FCB048993F907253D13CA1963FFBD96265F846943FDFBC9A785634923FFDA9F1D24D62903F887F1E23F2928D3F1B70C51A70C58A3F140678C2004F883F7B14AE47E17AA43FFBD96265F846A43F143BB1133BB1A33FA02C814DFBC9A23F967B1A61B9A7A13FFCA9F1D24D62A03F1E1E1E1E1E1E9E3F8B33DA3D6C7D9B3FFA189C8FC1F9983F907253D13CA1963F7B14AE47E17A943F13B08812B088923F3BDABC4F71C9903FE65097A51A748E3FCEBAC114F9AC8B3FE62C9B7FC634893F70810B5CE002873F909CE66BF5ECA03F3BDABC4F71C9A03FFCA9F1D24D62A03F20F8811FF8819F3F8A86F8E3D6E59D3FE0C08103070E9C3F024B7AF9D3169A3F181818181818983F40620177FA23963FFBD96265F846943F13B08812B088923F909CE66BF5EC903F028E45F8C7E98E3FF2F8C3018F3F8C3F2C686B179FD7893FC3ECE00822AD873F91FA47C6BCBA853F1CC7711CC7719C3FF0F8C3018F3F9C3FD0BAC114F9AC9B3F1B70C51A70C59A3F9A9999999999993FDDBEB27A973C983F176CC1166CC1963FEB0FF4480939953F143BB1133BB1933FDFBC9A785634923F3BDABC4F71C9903F028E45F8C7E98E3F1CC7711CC7718C3FA21CC5872A2C8A3F171818181818883FDEC08AB85633863F7B14AE47E17A843FDFBEB27A973C983F1A1818181818983FC6ECE00822AD973F72810B5CE002973F42620177FA23963F17F8E2EA071D953FFD13B03F01FB933FA12C814DFBC9923F9DA28C805394913FFDA9F1D24D62903FE65097A51A748E3FF2F8C3018F3F8C3FA21CC5872A2C8A3FDFBEB27A973C883F1A6701369F71863F6FAF2587B8CA843F4713E0AC7946833F38052FA7E0E5943F6DAF2587B8CA943F7914AE47E17A943FF913B03F01FB933FC0782BFB1C52933F11B08812B088923F957B1A61B9A7913FC69D25ECE6B7903F1EF8811FF8818F3F887F1E23F2928D3FCEBAC114F9AC8B3F2C686B179FD7893F171818181818883F1A6701369F71863F38052FA7E0E5843FED45C9D15B75833F77FB2181B71F823FDFBC9A785634923F78FB2181B71F923F74B83F3BEFE2913F121881111881913F11F0FE10F0FE903FFCA9F1D24D62903FB5DBA0AC10638F3F8A86F8E3D6E58D3F86490DD194588C3F1B70C51A70C58A3FE62C9B7FC634893FC3ECE00822AD873FDEC08AB85633863F6FAF2587B8CA843FED45C9D15B75833FDFBC9A785634823F801001BEFB07813F000000000000903F20E01FE01FE08F3F20F8811FF8818F3F028E45F8C7E98E3F1E1E1E1E1E1E8E3F1A5BFCA32C278D3FE0C08103070E8C3F5E90947FE8DB8A3F9A9999999999893F140678C2004F883F70810B5CE002873F91FA47C6BCBA853F7B14AE47E17A843F4713E0AC7946833F77FB2181B71F823F801001BEFB07813F000000000000803FDFBC9A785634923F78FB2181B71F923F74B83F3BEFE2913F121881111881913F11F0FE10F0FE903FFCA9F1D24D62903FB5DBA0AC10638F3F8A86F8E3D6E58D3F86490DD194588C3F1B70C51A70C58A3FE62C9B7FC634893FC3ECE00822AD873FDEC08AB85633863F6FAF2587B8CA843FED45C9D15B75833FDFBC9A785634823F801001BEFB07813F38052FA7E0E5943F6DAF2587B8CA943F7914AE47E17A943FF913B03F01FB933FC0782BFB1C52933F11B08812B088923F957B1A61B9A7913FC69D25ECE6B7903F1EF8811FF8818F3F887F1E23F2928D3FCEBAC114F9AC8B3F2C686B179FD7893F171818181818883F1A6701369F71863F38052FA7E0E5843FED45C9D15B75833F77FB2181B71F823FDFBEB27A973C983F1A1818181818983FC6ECE00822AD973F72810B5CE002973F42620177FA23963F17F8E2EA071D953FFD13B03F01FB933FA12C814DFBC9923F9DA28C805394913FFDA9F1D24D62903FE65097A51A748E3FF2F8C3018F3F8C3FA21CC5872A2C8A3FDFBEB27A973C883F1A6701369F71863F6FAF2587B8CA843F4713E0AC7946833F1CC7711CC7719C3FF0F8C3018F3F9C3FD0BAC114F9AC9B3F1B70C51A70C59A3F9A9999999999993FDDBEB27A973C983F176CC1166CC1963FEB0FF4480939953F143BB1133BB1933FDFBC9A785634923F3BDABC4F71C9903F028E45F8C7E98E3F1CC7711CC7718C3FA21CC5872A2C8A3F171818181818883FDEC08AB85633863F7B14AE47E17A843F909CE66BF5ECA03F3BDABC4F71C9A03FFCA9F1D24D62A03F20F8811FF8819F3F8A86F8E3D6E59D3FE0C08103070E9C3F024B7AF9D3169A3F181818181818983F40620177FA23963FFBD96265F846943F13B08812B088923F909CE66BF5EC903F028E45F8C7E98E3FF2F8C3018F3F8C3F2C686B179FD7893FC3ECE00822AD873F91FA47C6BCBA853F7B14AE47E17AA43FFBD96265F846A43F143BB1133BB1A33FA02C814DFBC9A23F967B1A61B9A7A13FFCA9F1D24D62A03F1E1E1E1E1E1E9E3F8B33DA3D6C7D9B3FFA189C8FC1F9983F907253D13CA1963F7B14AE47E17A943F13B08812B088923F3BDABC4F71C9903FE65097A51A748E3FCEBAC114F9AC8B3FE62C9B7FC634893F70810B5CE002873FE0E9D6FCB048A93FFA189C8FC1F9A83F181818181818A83F176CC1166CC1A63F15F8E2EA071DA53FC1782BFB1C52A33F121881111881A13F20F8811FF8819F3FF0F8C3018F3F9C3FE0E9D6FCB048993F907253D13CA1963FFBD96265F846943FDFBC9A785634923FFDA9F1D24D62903F887F1E23F2928D3F1B70C51A70C58A3F140678C2004F883F000000000000B03F20F8811FF881AF3F1E1E1E1E1E1EAE3FE0C08103070EAC3F9A9999999999A93F70810B5CE002A73F7B14AE47E17AA43F77FB2181B71FA23F000000000000A03FF0F8C3018F3F9C3FFA189C8FC1F9983F40620177FA23963F143BB1133BB1933F9DA28C805394913F1EF8811FF8818F3F86490DD194588C3F9A9999999999893F38052FA7E0E5B43F7914AE47E17AB43FC0782BFB1C52B33F957B1A61B9A7B13F1EF8811FF881AF3FCEBAC114F9ACAB3F171818181818A83F38052FA7E0E5A43F77FB2181B71FA23F20F8811FF8819F3F8B33DA3D6C7D9B3F181818181818983FEB0FF4480939953FA12C814DFBC9923FC69D25ECE6B7903F8A86F8E3D6E58D3F5E90947FE8DB8A3F1CC7711CC771BC3FD0BAC114F9ACBB3F9A9999999999B93F176CC1166CC1B63F143BB1133BB1B33F3BDABC4F71C9B03F1CC7711CC771AC3F171818181818A83F7B14AE47E17AA43F121881111881A13F1E1E1E1E1E1E9E3F024B7AF9D3169A3F176CC1166CC1963FFD13B03F01FB933F957B1A61B9A7913FB5DBA0AC10638F3FE0C08103070E8C3F7B14AE47E17AC43F143BB1133BB1C33F967B1A61B9A7C13F1E1E1E1E1E1EBE3FFA189C8FC1F9B83F7B14AE47E17AB43F3BDABC4F71C9B03FCEBAC114F9ACAB3F70810B5CE002A73FC1782BFB1C52A33FFCA9F1D24D62A03FE0C08103070E9C3FDDBEB27A973C983F17F8E2EA071D953F11B08812B088923FFCA9F1D24D62903F1A5BFCA32C278D3F000000000000D03F1E1E1E1E1E1ECE3F9A9999999999C93F7B14AE47E17AC43F000000000000C03FFA189C8FC1F9B83F143BB1133BB1B33F1EF8811FF881AF3F9A9999999999A93F15F8E2EA071DA53F967B1A61B9A7A13F8A86F8E3D6E59D3F9A9999999999993F42620177FA23963FC0782BFB1C52933F11F0FE10F0FE903F1E1E1E1E1E1E8E3F1CC7711CC771DC3F9A9999999999D93F143BB1133BB1D33F1CC7711CC771CC3F7B14AE47E17AC43F1E1E1E1E1E1EBE3F176CC1166CC1B63F957B1A61B9A7B13FE0C08103070EAC3F176CC1166CC1A63FA02C814DFBC9A23F20F8811FF8819F3F1B70C51A70C59A3F72810B5CE002973FF913B03F01FB933F121881111881913F028E45F8C7E98E3F000000000000F03F9A9999999999E93F000000000000E03F143BB1133BB1D33F9A9999999999C93F967B1A61B9A7C13F9A9999999999B93FC0782BFB1C52B33F1E1E1E1E1E1EAE3F181818181818A83F143BB1133BB1A33FFCA9F1D24D62A03FD0BAC114F9AC9B3FC6ECE00822AD973F7914AE47E17A943F74B83F3BEFE2913F20F8811FF8818F3F000000000000104000000000000000409A9999999999E93F9A9999999999D93F1E1E1E1E1E1ECE3F143BB1133BB1C33FD0BAC114F9ACBB3F7914AE47E17AB43F20F8811FF881AF3FFA189C8FC1F9A83FFBD96265F846A43F3BDABC4F71C9A03FF0F8C3018F3F9C3F1A1818181818983F6DAF2587B8CA943F78FB2181B71F923F20E01FE01FE08F3F"> : tensor<32x17xf64>
    %cst_4 = stablehlo.constant dense<[0.000000e+00, 0.39269908169872414, 0.78539816339744828, 1.1780972450961724, 1.5707963267948966, 1.9634954084936207, 2.3561944901923448, 2.748893571891069, 3.1415926535897931, 3.5342917352885173, 3.9269908169872414, 4.3196898986859651, 4.7123889803846897, 5.1050880620834143, 5.497787143782138, 5.8904862254808616, 6.2831853071795862, 6.6758843888783108, 7.0685834705770345, 7.4612825522757582, 7.8539816339744828, 8.2466807156732074, 8.6393797973719302, 9.0320788790706548, 9.4247779607693793, 9.8174770424681039, 10.210176124166829, 10.602875205865551, 10.995574287564276, 11.388273369263, 11.780972450961723, 12.173671532660448]> : tensor<32xf64>
    %cst_5 = stablehlo.constant dense<[0.000000e+00, 0.39269908169872414, 0.78539816339744828, 1.1780972450961724, 1.5707963267948966, 1.9634954084936207, 2.3561944901923448, 2.748893571891069, 3.1415926535897931, 3.5342917352885173, 3.9269908169872414, 4.3196898986859651, 4.7123889803846897, 5.1050880620834143, 5.497787143782138, 5.8904862254808616, 6.2831853071795862, 6.6758843888783108, 7.0685834705770345, 7.4612825522757582, 7.8539816339744828, 8.2466807156732074, 8.6393797973719302, 9.0320788790706548, 9.4247779607693793, 9.8174770424681039, 10.210176124166829, 10.602875205865551, 10.995574287564276, 11.388273369263, 11.780972450961723, 12.173671532660448]> : tensor<32xf64>
    %c_6 = stablehlo.constant dense<0> : tensor<i64>
    %0:10 = stablehlo.while(%iterArg = %cst, %iterArg_9 = %c, %iterArg_10 = %cst_0, %iterArg_11 = %cst_1, %iterArg_12 = %cst_2, %iterArg_13 = %cst_3, %iterArg_14 = %c_6, %iterArg_15 = %arg2, %iterArg_16 = %arg0, %iterArg_17 = %arg1) : tensor<32xf64>, tensor<6xi32>, tensor<32xf64>, tensor<32x1xf64>, tensor<1x17xf64>, tensor<32x17xf64>, tensor<i64>, tensor<32x32x32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>
    cond {
      %c_18 = stablehlo.constant dense<128> : tensor<i64>
      %3 = stablehlo.compare  LT, %iterArg_14, %c_18,  SIGNED : (tensor<i64>, tensor<i64>) -> tensor<i1>
      stablehlo.return %3 : tensor<i1>
    } do {
      %3:3 = func.call @closed_call(%iterArg, %iterArg_9, %iterArg_10, %iterArg_11, %iterArg_12, %iterArg_13, %iterArg_15, %iterArg_16, %iterArg_17) : (tensor<32xf64>, tensor<6xi32>, tensor<32xf64>, tensor<32x1xf64>, tensor<1x17xf64>, tensor<32x17xf64>, tensor<32x32x32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>) -> (tensor<32x32x32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>)
      %c_18 = stablehlo.constant dense<1> : tensor<i64>
      %4 = stablehlo.add %iterArg_14, %c_18 : tensor<i64>
      stablehlo.return %iterArg, %iterArg_9, %iterArg_10, %iterArg_11, %iterArg_12, %iterArg_13, %4, %3#0, %3#1, %3#2 : tensor<32xf64>, tensor<6xi32>, tensor<32xf64>, tensor<32x1xf64>, tensor<1x17xf64>, tensor<32x17xf64>, tensor<i64>, tensor<32x32x32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>
    }
    %cst_7 = stablehlo.constant dense<6.400000e+00> : tensor<f64>
    %1 = stablehlo.add %arg4, %cst_7 : tensor<f64>
    %c_8 = stablehlo.constant dense<128> : tensor<i64>
    %2 = stablehlo.add %arg5, %c_8 : tensor<i64>
    return %cst_4, %cst_5, %cst, %cst_0, %cst_1, %cst_2, %cst_3, %c, %0#8, %0#9, %0#7, %arg3, %1, %2 : tensor<32xf64>, tensor<32xf64>, tensor<32xf64>, tensor<32xf64>, tensor<32x1xf64>, tensor<1x17xf64>, tensor<32x17xf64>, tensor<6xi32>, tensor<32x32xf64>, tensor<32x32xf64>, tensor<32x32x32x32xf64>, tensor<32x32xf64>, tensor<f64>, tensor<i64>
  }
  func.func private @closed_call(%arg0: tensor<32xf64>, %arg1: tensor<6xi32>, %arg2: tensor<32xf64>, %arg3: tensor<32x1xf64>, %arg4: tensor<1x17xf64>, %arg5: tensor<32x17xf64>, %arg6: tensor<32x32x32x32xf64>, %arg7: tensor<32x32xf64>, %arg8: tensor<32x32xf64>) -> (tensor<32x32x32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>) {
    %0 = stablehlo.broadcast_in_dim %arg0, dims = [1] : (tensor<32xf64>) -> tensor<1x32x1xf64>
    %1 = stablehlo.transpose %arg6, dims = [1, 2, 3, 0] : (tensor<32x32x32x32xf64>) -> tensor<32x32x32x32xf64>
    %2 = stablehlo.reshape %1 : (tensor<32x32x32x32xf64>) -> tensor<32768x32xf64>
    %3 = stablehlo.broadcast_in_dim %0, dims = [0, 1, 2] : (tensor<1x32x1xf64>) -> tensor<32x32x32xf64>
    %4 = stablehlo.reshape %3 : (tensor<32x32x32xf64>) -> tensor<32768xf64>
    %cst = stablehlo.constant dense<2.500000e-02> : tensor<f64>
    %cst_0 = stablehlo.constant dense<0.39269908169872414> : tensor<f64>
    %5 = call @advect_1d_vectorized(%2, %4, %cst, %cst_0, %arg1) : (tensor<32768x32xf64>, tensor<32768xf64>, tensor<f64>, tensor<f64>, tensor<6xi32>) -> tensor<32768x32xf64>
    %6 = stablehlo.reshape %5 : (tensor<32768x32xf64>) -> tensor<32x32x32x32xf64>
    %7 = stablehlo.transpose %6, dims = [3, 0, 1, 2] : (tensor<32x32x32x32xf64>) -> tensor<32x32x32x32xf64>
    %8 = stablehlo.broadcast_in_dim %arg2, dims = [2] : (tensor<32xf64>) -> tensor<1x1x32xf64>
    %9 = stablehlo.transpose %7, dims = [0, 2, 3, 1] : (tensor<32x32x32x32xf64>) -> tensor<32x32x32x32xf64>
    %10 = stablehlo.reshape %9 : (tensor<32x32x32x32xf64>) -> tensor<32768x32xf64>
    %11 = stablehlo.broadcast_in_dim %8, dims = [0, 1, 2] : (tensor<1x1x32xf64>) -> tensor<32x32x32xf64>
    %12 = stablehlo.reshape %11 : (tensor<32x32x32xf64>) -> tensor<32768xf64>
    %cst_1 = stablehlo.constant dense<2.500000e-02> : tensor<f64>
    %cst_2 = stablehlo.constant dense<0.39269908169872414> : tensor<f64>
    %13 = call @advect_1d_vectorized(%10, %12, %cst_1, %cst_2, %arg1) : (tensor<32768x32xf64>, tensor<32768xf64>, tensor<f64>, tensor<f64>, tensor<6xi32>) -> tensor<32768x32xf64>
    %14 = stablehlo.reshape %13 : (tensor<32768x32xf64>) -> tensor<32x32x32x32xf64>
    %15 = stablehlo.transpose %14, dims = [0, 3, 1, 2] : (tensor<32x32x32x32xf64>) -> tensor<32x32x32x32xf64>
    %cst_3 = stablehlo.constant dense<0.32258064516129031> : tensor<f64>
    %cst_4 = stablehlo.constant dense<0.32258064516129031> : tensor<f64>
    %16:4 = call @solve_poisson(%15, %arg3, %arg4, %arg5, %cst_3, %cst_4) : (tensor<32x32x32x32xf64>, tensor<32x1xf64>, tensor<1x17xf64>, tensor<32x17xf64>, tensor<f64>, tensor<f64>) -> (tensor<32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>)
    %17 = stablehlo.broadcast_in_dim %16#0, dims = [0, 1] : (tensor<32x32xf64>) -> tensor<32x32x1xf64>
    %18 = stablehlo.transpose %15, dims = [0, 1, 3, 2] : (tensor<32x32x32x32xf64>) -> tensor<32x32x32x32xf64>
    %19 = stablehlo.reshape %18 : (tensor<32x32x32x32xf64>) -> tensor<32768x32xf64>
    %20 = stablehlo.broadcast_in_dim %17, dims = [0, 1, 2] : (tensor<32x32x1xf64>) -> tensor<32x32x32xf64>
    %21 = stablehlo.reshape %20 : (tensor<32x32x32xf64>) -> tensor<32768xf64>
    %cst_5 = stablehlo.constant dense<5.000000e-02> : tensor<f64>
    %cst_6 = stablehlo.constant dense<0.32258064516129031> : tensor<f64>
    %22 = call @advect_1d_vectorized_61(%19, %21, %cst_5, %cst_6, %arg1) : (tensor<32768x32xf64>, tensor<32768xf64>, tensor<f64>, tensor<f64>, tensor<6xi32>) -> tensor<32768x32xf64>
    %23 = stablehlo.reshape %22 : (tensor<32768x32xf64>) -> tensor<32x32x32x32xf64>
    %24 = stablehlo.transpose %23, dims = [0, 1, 3, 2] : (tensor<32x32x32x32xf64>) -> tensor<32x32x32x32xf64>
    %25 = stablehlo.broadcast_in_dim %16#1, dims = [0, 1] : (tensor<32x32xf64>) -> tensor<32x32x1xf64>
    %26 = stablehlo.reshape %24 : (tensor<32x32x32x32xf64>) -> tensor<32768x32xf64>
    %27 = stablehlo.broadcast_in_dim %25, dims = [0, 1, 2] : (tensor<32x32x1xf64>) -> tensor<32x32x32xf64>
    %28 = stablehlo.reshape %27 : (tensor<32x32x32xf64>) -> tensor<32768xf64>
    %cst_7 = stablehlo.constant dense<5.000000e-02> : tensor<f64>
    %cst_8 = stablehlo.constant dense<0.32258064516129031> : tensor<f64>
    %29 = call @advect_1d_vectorized_61(%26, %28, %cst_7, %cst_8, %arg1) : (tensor<32768x32xf64>, tensor<32768xf64>, tensor<f64>, tensor<f64>, tensor<6xi32>) -> tensor<32768x32xf64>
    %30 = stablehlo.reshape %29 : (tensor<32768x32xf64>) -> tensor<32x32x32x32xf64>
    %31 = stablehlo.broadcast_in_dim %arg2, dims = [2] : (tensor<32xf64>) -> tensor<1x1x32xf64>
    %32 = stablehlo.transpose %30, dims = [0, 2, 3, 1] : (tensor<32x32x32x32xf64>) -> tensor<32x32x32x32xf64>
    %33 = stablehlo.reshape %32 : (tensor<32x32x32x32xf64>) -> tensor<32768x32xf64>
    %34 = stablehlo.broadcast_in_dim %31, dims = [0, 1, 2] : (tensor<1x1x32xf64>) -> tensor<32x32x32xf64>
    %35 = stablehlo.reshape %34 : (tensor<32x32x32xf64>) -> tensor<32768xf64>
    %cst_9 = stablehlo.constant dense<2.500000e-02> : tensor<f64>
    %cst_10 = stablehlo.constant dense<0.39269908169872414> : tensor<f64>
    %36 = call @advect_1d_vectorized(%33, %35, %cst_9, %cst_10, %arg1) : (tensor<32768x32xf64>, tensor<32768xf64>, tensor<f64>, tensor<f64>, tensor<6xi32>) -> tensor<32768x32xf64>
    %37 = stablehlo.reshape %36 : (tensor<32768x32xf64>) -> tensor<32x32x32x32xf64>
    %38 = stablehlo.transpose %37, dims = [0, 3, 1, 2] : (tensor<32x32x32x32xf64>) -> tensor<32x32x32x32xf64>
    %39 = stablehlo.broadcast_in_dim %arg0, dims = [1] : (tensor<32xf64>) -> tensor<1x32x1xf64>
    %40 = stablehlo.transpose %38, dims = [1, 2, 3, 0] : (tensor<32x32x32x32xf64>) -> tensor<32x32x32x32xf64>
    %41 = stablehlo.reshape %40 : (tensor<32x32x32x32xf64>) -> tensor<32768x32xf64>
    %42 = stablehlo.broadcast_in_dim %39, dims = [0, 1, 2] : (tensor<1x32x1xf64>) -> tensor<32x32x32xf64>
    %43 = stablehlo.reshape %42 : (tensor<32x32x32xf64>) -> tensor<32768xf64>
    %cst_11 = stablehlo.constant dense<2.500000e-02> : tensor<f64>
    %cst_12 = stablehlo.constant dense<0.39269908169872414> : tensor<f64>
    %44 = call @advect_1d_vectorized(%41, %43, %cst_11, %cst_12, %arg1) : (tensor<32768x32xf64>, tensor<32768xf64>, tensor<f64>, tensor<f64>, tensor<6xi32>) -> tensor<32768x32xf64>
    %45 = stablehlo.reshape %44 : (tensor<32768x32xf64>) -> tensor<32x32x32x32xf64>
    %46 = stablehlo.transpose %45, dims = [3, 0, 1, 2] : (tensor<32x32x32x32xf64>) -> tensor<32x32x32x32xf64>
    return %46, %16#2, %16#3 : tensor<32x32x32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>
  }
  func.func private @advect_1d_vectorized(%arg0: tensor<32768x32xf64>, %arg1: tensor<32768xf64>, %arg2: tensor<f64>, %arg3: tensor<f64>, %arg4: tensor<6xi32>) -> tensor<32768x32xf64> {
    %0 = stablehlo.iota dim = 0 : tensor<32xi32>
    %1 = stablehlo.broadcast_in_dim %arg1, dims = [0] : (tensor<32768xf64>) -> tensor<32768x1xf64>
    %2 = stablehlo.convert %arg2 : tensor<f64>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %4 = stablehlo.multiply %1, %3 : tensor<32768x1xf64>
    %5 = stablehlo.convert %arg3 : tensor<f64>
    %6 = stablehlo.broadcast_in_dim %5, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %7 = stablehlo.divide %4, %6 : tensor<32768x1xf64>
    %8 = stablehlo.floor %7 : tensor<32768x1xf64>
    %9 = stablehlo.subtract %7, %8 : tensor<32768x1xf64>
    %cst = stablehlo.constant dense<1.000000e+00> : tensor<f64>
    %10 = stablehlo.broadcast_in_dim %cst, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %11 = stablehlo.subtract %10, %9 : tensor<32768x1xf64>
    %12 = stablehlo.broadcast_in_dim %0, dims = [1] : (tensor<32xi32>) -> tensor<1x32xi32>
    %13 = stablehlo.convert %8 : (tensor<32768x1xf64>) -> tensor<32768x1xi32>
    %14 = stablehlo.broadcast_in_dim %12, dims = [0, 1] : (tensor<1x32xi32>) -> tensor<32768x32xi32>
    %15 = stablehlo.broadcast_in_dim %13, dims = [0, 1] : (tensor<32768x1xi32>) -> tensor<32768x32xi32>
    %16 = stablehlo.subtract %14, %15 : tensor<32768x32xi32>
    %c = stablehlo.constant dense<1> : tensor<i32>
    %17 = stablehlo.broadcast_in_dim %c, dims = [] : (tensor<i32>) -> tensor<32768x32xi32>
    %18 = stablehlo.subtract %16, %17 : tensor<32768x32xi32>
    %19 = stablehlo.broadcast_in_dim %18, dims = [0, 1] : (tensor<32768x32xi32>) -> tensor<32768x32x1xi32>
    %20 = stablehlo.broadcast_in_dim %arg4, dims = [2] : (tensor<6xi32>) -> tensor<1x1x6xi32>
    %21 = stablehlo.broadcast_in_dim %19, dims = [0, 1, 2] : (tensor<32768x32x1xi32>) -> tensor<32768x32x6xi32>
    %22 = stablehlo.broadcast_in_dim %20, dims = [0, 1, 2] : (tensor<1x1x6xi32>) -> tensor<32768x32x6xi32>
    %23 = stablehlo.add %21, %22 : tensor<32768x32x6xi32>
    %c_0 = stablehlo.constant dense<32> : tensor<i64>
    %24 = call @remainder(%23, %c_0) : (tensor<32768x32x6xi32>, tensor<i64>) -> tensor<32768x32x6xi32>
    %25 = stablehlo.iota dim = 0 : tensor<32768xi64>
    %26 = stablehlo.broadcast_in_dim %25, dims = [0] : (tensor<32768xi64>) -> tensor<32768x1x1xi64>
    %c_1 = stablehlo.constant dense<32> : tensor<i64>
    %27 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i64>) -> tensor<32768x1x1xi64>
    %28 = stablehlo.multiply %26, %27 : tensor<32768x1x1xi64>
    %29 = stablehlo.convert %24 : (tensor<32768x32x6xi32>) -> tensor<32768x32x6xi64>
    %30 = stablehlo.broadcast_in_dim %28, dims = [0, 1, 2] : (tensor<32768x1x1xi64>) -> tensor<32768x32x6xi64>
    %31 = stablehlo.add %30, %29 : tensor<32768x32x6xi64>
    %32 = stablehlo.reshape %arg0 : (tensor<32768x32xf64>) -> tensor<1048576xf64>
    %33 = stablehlo.reshape %31 : (tensor<32768x32x6xi64>) -> tensor<6291456xi64>
    %c_2 = stablehlo.constant dense<0> : tensor<i64>
    %34 = stablehlo.broadcast_in_dim %c_2, dims = [] : (tensor<i64>) -> tensor<6291456xi64>
    %35 = stablehlo.compare  LT, %33, %34,  SIGNED : (tensor<6291456xi64>, tensor<6291456xi64>) -> tensor<6291456xi1>
    %c_3 = stablehlo.constant dense<1048576> : tensor<i64>
    %36 = stablehlo.broadcast_in_dim %c_3, dims = [] : (tensor<i64>) -> tensor<6291456xi64>
    %37 = stablehlo.add %33, %36 : tensor<6291456xi64>
    %38 = stablehlo.select %35, %37, %33 : tensor<6291456xi1>, tensor<6291456xi64>
    %39 = stablehlo.convert %38 : (tensor<6291456xi64>) -> tensor<6291456xi32>
    %40 = stablehlo.broadcast_in_dim %39, dims = [0] : (tensor<6291456xi32>) -> tensor<6291456x1xi32>
    %41 = "stablehlo.gather"(%32, %40) <{dimension_numbers = #stablehlo.gather<collapsed_slice_dims = [0], start_index_map = [0], index_vector_dim = 1>, indices_are_sorted = false, slice_sizes = array<i64: 1>}> : (tensor<1048576xf64>, tensor<6291456x1xi32>) -> tensor<6291456xf64>
    %42 = stablehlo.reshape %41 : (tensor<6291456xf64>) -> tensor<32768x32x6xf64>
    %43 = stablehlo.multiply %11, %11 : tensor<32768x1xf64>
    %44 = stablehlo.multiply %43, %11 : tensor<32768x1xf64>
    %45 = stablehlo.multiply %44, %11 : tensor<32768x1xf64>
    %46 = stablehlo.multiply %45, %11 : tensor<32768x1xf64>
    %cst_4 = stablehlo.constant dense<2.000000e+01> : tensor<f64>
    %47 = stablehlo.broadcast_in_dim %cst_4, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %48 = stablehlo.divide %11, %47 : tensor<32768x1xf64>
    %cst_5 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %49 = stablehlo.broadcast_in_dim %cst_5, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %50 = stablehlo.divide %43, %49 : tensor<32768x1xf64>
    %51 = stablehlo.subtract %48, %50 : tensor<32768x1xf64>
    %cst_6 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %52 = stablehlo.broadcast_in_dim %cst_6, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %53 = stablehlo.divide %44, %52 : tensor<32768x1xf64>
    %54 = stablehlo.subtract %51, %53 : tensor<32768x1xf64>
    %cst_7 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %55 = stablehlo.broadcast_in_dim %cst_7, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %56 = stablehlo.divide %45, %55 : tensor<32768x1xf64>
    %57 = stablehlo.add %54, %56 : tensor<32768x1xf64>
    %cst_8 = stablehlo.constant dense<1.200000e+02> : tensor<f64>
    %58 = stablehlo.broadcast_in_dim %cst_8, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %59 = stablehlo.divide %46, %58 : tensor<32768x1xf64>
    %60 = stablehlo.subtract %57, %59 : tensor<32768x1xf64>
    %cst_9 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %61 = stablehlo.broadcast_in_dim %cst_9, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %62 = stablehlo.divide %11, %61 : tensor<32768x1xf64>
    %63 = stablehlo.negate %62 : tensor<32768x1xf64>
    %cst_10 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %64 = stablehlo.broadcast_in_dim %cst_10, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %65 = stablehlo.multiply %64, %43 : tensor<32768x1xf64>
    %cst_11 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %66 = stablehlo.broadcast_in_dim %cst_11, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %67 = stablehlo.divide %65, %66 : tensor<32768x1xf64>
    %68 = stablehlo.add %63, %67 : tensor<32768x1xf64>
    %cst_12 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %69 = stablehlo.broadcast_in_dim %cst_12, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %70 = stablehlo.divide %44, %69 : tensor<32768x1xf64>
    %71 = stablehlo.subtract %68, %70 : tensor<32768x1xf64>
    %cst_13 = stablehlo.constant dense<6.000000e+00> : tensor<f64>
    %72 = stablehlo.broadcast_in_dim %cst_13, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %73 = stablehlo.divide %45, %72 : tensor<32768x1xf64>
    %74 = stablehlo.subtract %71, %73 : tensor<32768x1xf64>
    %cst_14 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %75 = stablehlo.broadcast_in_dim %cst_14, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %76 = stablehlo.divide %46, %75 : tensor<32768x1xf64>
    %77 = stablehlo.add %74, %76 : tensor<32768x1xf64>
    %cst_15 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %78 = stablehlo.broadcast_in_dim %cst_15, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %79 = stablehlo.divide %11, %78 : tensor<32768x1xf64>
    %cst_16 = stablehlo.constant dense<1.000000e+00> : tensor<f64>
    %80 = stablehlo.broadcast_in_dim %cst_16, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %81 = stablehlo.subtract %80, %79 : tensor<32768x1xf64>
    %cst_17 = stablehlo.constant dense<5.000000e+00> : tensor<f64>
    %82 = stablehlo.broadcast_in_dim %cst_17, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %83 = stablehlo.multiply %82, %43 : tensor<32768x1xf64>
    %cst_18 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %84 = stablehlo.broadcast_in_dim %cst_18, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %85 = stablehlo.divide %83, %84 : tensor<32768x1xf64>
    %86 = stablehlo.subtract %81, %85 : tensor<32768x1xf64>
    %cst_19 = stablehlo.constant dense<5.000000e+00> : tensor<f64>
    %87 = stablehlo.broadcast_in_dim %cst_19, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %88 = stablehlo.multiply %87, %44 : tensor<32768x1xf64>
    %cst_20 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %89 = stablehlo.broadcast_in_dim %cst_20, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %90 = stablehlo.divide %88, %89 : tensor<32768x1xf64>
    %91 = stablehlo.add %86, %90 : tensor<32768x1xf64>
    %cst_21 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %92 = stablehlo.broadcast_in_dim %cst_21, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %93 = stablehlo.divide %45, %92 : tensor<32768x1xf64>
    %94 = stablehlo.add %91, %93 : tensor<32768x1xf64>
    %cst_22 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %95 = stablehlo.broadcast_in_dim %cst_22, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %96 = stablehlo.divide %46, %95 : tensor<32768x1xf64>
    %97 = stablehlo.subtract %94, %96 : tensor<32768x1xf64>
    %cst_23 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %98 = stablehlo.broadcast_in_dim %cst_23, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %99 = stablehlo.multiply %98, %43 : tensor<32768x1xf64>
    %cst_24 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %100 = stablehlo.broadcast_in_dim %cst_24, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %101 = stablehlo.divide %99, %100 : tensor<32768x1xf64>
    %102 = stablehlo.add %11, %101 : tensor<32768x1xf64>
    %cst_25 = stablehlo.constant dense<7.000000e+00> : tensor<f64>
    %103 = stablehlo.broadcast_in_dim %cst_25, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %104 = stablehlo.multiply %103, %44 : tensor<32768x1xf64>
    %cst_26 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %105 = stablehlo.broadcast_in_dim %cst_26, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %106 = stablehlo.divide %104, %105 : tensor<32768x1xf64>
    %107 = stablehlo.subtract %102, %106 : tensor<32768x1xf64>
    %cst_27 = stablehlo.constant dense<6.000000e+00> : tensor<f64>
    %108 = stablehlo.broadcast_in_dim %cst_27, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %109 = stablehlo.divide %45, %108 : tensor<32768x1xf64>
    %110 = stablehlo.subtract %107, %109 : tensor<32768x1xf64>
    %cst_28 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %111 = stablehlo.broadcast_in_dim %cst_28, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %112 = stablehlo.divide %46, %111 : tensor<32768x1xf64>
    %113 = stablehlo.add %110, %112 : tensor<32768x1xf64>
    %cst_29 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %114 = stablehlo.broadcast_in_dim %cst_29, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %115 = stablehlo.divide %11, %114 : tensor<32768x1xf64>
    %116 = stablehlo.negate %115 : tensor<32768x1xf64>
    %cst_30 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %117 = stablehlo.broadcast_in_dim %cst_30, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %118 = stablehlo.divide %43, %117 : tensor<32768x1xf64>
    %119 = stablehlo.subtract %116, %118 : tensor<32768x1xf64>
    %cst_31 = stablehlo.constant dense<7.000000e+00> : tensor<f64>
    %120 = stablehlo.broadcast_in_dim %cst_31, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %121 = stablehlo.multiply %120, %44 : tensor<32768x1xf64>
    %cst_32 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %122 = stablehlo.broadcast_in_dim %cst_32, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %123 = stablehlo.divide %121, %122 : tensor<32768x1xf64>
    %124 = stablehlo.add %119, %123 : tensor<32768x1xf64>
    %cst_33 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %125 = stablehlo.broadcast_in_dim %cst_33, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %126 = stablehlo.divide %45, %125 : tensor<32768x1xf64>
    %127 = stablehlo.add %124, %126 : tensor<32768x1xf64>
    %cst_34 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %128 = stablehlo.broadcast_in_dim %cst_34, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %129 = stablehlo.divide %46, %128 : tensor<32768x1xf64>
    %130 = stablehlo.subtract %127, %129 : tensor<32768x1xf64>
    %cst_35 = stablehlo.constant dense<3.000000e+01> : tensor<f64>
    %131 = stablehlo.broadcast_in_dim %cst_35, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %132 = stablehlo.divide %11, %131 : tensor<32768x1xf64>
    %cst_36 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %133 = stablehlo.broadcast_in_dim %cst_36, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %134 = stablehlo.divide %44, %133 : tensor<32768x1xf64>
    %135 = stablehlo.subtract %132, %134 : tensor<32768x1xf64>
    %cst_37 = stablehlo.constant dense<1.200000e+02> : tensor<f64>
    %136 = stablehlo.broadcast_in_dim %cst_37, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %137 = stablehlo.divide %46, %136 : tensor<32768x1xf64>
    %138 = stablehlo.add %135, %137 : tensor<32768x1xf64>
    %139 = stablehlo.slice %42 [0:32768, 0:32, 0:1] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %140 = stablehlo.reshape %139 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %141 = stablehlo.broadcast_in_dim %60, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %142 = stablehlo.multiply %141, %140 : tensor<32768x32xf64>
    %143 = stablehlo.slice %42 [0:32768, 0:32, 1:2] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %144 = stablehlo.reshape %143 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %145 = stablehlo.broadcast_in_dim %77, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %146 = stablehlo.multiply %145, %144 : tensor<32768x32xf64>
    %147 = stablehlo.add %142, %146 : tensor<32768x32xf64>
    %148 = stablehlo.slice %42 [0:32768, 0:32, 2:3] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %149 = stablehlo.reshape %148 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %150 = stablehlo.broadcast_in_dim %97, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %151 = stablehlo.multiply %150, %149 : tensor<32768x32xf64>
    %152 = stablehlo.add %147, %151 : tensor<32768x32xf64>
    %153 = stablehlo.slice %42 [0:32768, 0:32, 3:4] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %154 = stablehlo.reshape %153 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %155 = stablehlo.broadcast_in_dim %113, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %156 = stablehlo.multiply %155, %154 : tensor<32768x32xf64>
    %157 = stablehlo.add %152, %156 : tensor<32768x32xf64>
    %158 = stablehlo.slice %42 [0:32768, 0:32, 4:5] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %159 = stablehlo.reshape %158 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %160 = stablehlo.broadcast_in_dim %130, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %161 = stablehlo.multiply %160, %159 : tensor<32768x32xf64>
    %162 = stablehlo.add %157, %161 : tensor<32768x32xf64>
    %163 = stablehlo.slice %42 [0:32768, 0:32, 5:6] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %164 = stablehlo.reshape %163 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %165 = stablehlo.broadcast_in_dim %138, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %166 = stablehlo.multiply %165, %164 : tensor<32768x32xf64>
    %167 = stablehlo.add %162, %166 : tensor<32768x32xf64>
    return %167 : tensor<32768x32xf64>
  }
  func.func private @remainder(%arg0: tensor<32768x32x6xi32>, %arg1: tensor<i64>) -> tensor<32768x32x6xi32> {
    %0 = stablehlo.convert %arg1 : (tensor<i64>) -> tensor<i32>
    %c = stablehlo.constant dense<0> : tensor<i32>
    %1 = stablehlo.compare  EQ, %0, %c,  SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
    %c_0 = stablehlo.constant dense<1> : tensor<i32>
    %2 = call @_where(%1, %c_0, %0) : (tensor<i1>, tensor<i32>, tensor<i32>) -> tensor<i32>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %4 = stablehlo.remainder %arg0, %3 : tensor<32768x32x6xi32>
    %c_1 = stablehlo.constant dense<0> : tensor<i32>
    %5 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %6 = stablehlo.compare  NE, %4, %5,  SIGNED : (tensor<32768x32x6xi32>, tensor<32768x32x6xi32>) -> tensor<32768x32x6xi1>
    %c_2 = stablehlo.constant dense<0> : tensor<i32>
    %7 = stablehlo.broadcast_in_dim %c_2, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %8 = stablehlo.compare  LT, %4, %7,  SIGNED : (tensor<32768x32x6xi32>, tensor<32768x32x6xi32>) -> tensor<32768x32x6xi1>
    %c_3 = stablehlo.constant dense<0> : tensor<i32>
    %9 = stablehlo.compare  LT, %2, %c_3,  SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
    %10 = stablehlo.broadcast_in_dim %9, dims = [] : (tensor<i1>) -> tensor<32768x32x6xi1>
    %11 = stablehlo.compare  NE, %8, %10,  UNSIGNED : (tensor<32768x32x6xi1>, tensor<32768x32x6xi1>) -> tensor<32768x32x6xi1>
    %12 = stablehlo.and %11, %6 : tensor<32768x32x6xi1>
    %13 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %14 = stablehlo.add %4, %13 : tensor<32768x32x6xi32>
    %15 = stablehlo.select %12, %14, %4 : tensor<32768x32x6xi1>, tensor<32768x32x6xi32>
    return %15 : tensor<32768x32x6xi32>
  }
  func.func private @_where(%arg0: tensor<i1>, %arg1: tensor<i32>, %arg2: tensor<i32>) -> tensor<i32> {
    %0 = stablehlo.select %arg0, %arg1, %arg2 : tensor<i1>, tensor<i32>
    return %0 : tensor<i32>
  }
  func.func private @solve_poisson(%arg0: tensor<32x32x32x32xf64>, %arg1: tensor<32x1xf64>, %arg2: tensor<1x17xf64>, %arg3: tensor<32x17xf64>, %arg4: tensor<f64>, %arg5: tensor<f64>) -> (tensor<32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>) {
    %cst = stablehlo.constant dense<0.000000e+00> : tensor<f64>
    %0 = stablehlo.reduce(%arg0 init: %cst) applies stablehlo.add across dimensions = [2, 3] : (tensor<32x32x32x32xf64>, tensor<f64>) -> tensor<32x32xf64>
    %1 = stablehlo.convert %arg4 : tensor<f64>
    %2 = stablehlo.broadcast_in_dim %1, dims = [] : (tensor<f64>) -> tensor<32x32xf64>
    %3 = stablehlo.multiply %0, %2 : tensor<32x32xf64>
    %4 = stablehlo.convert %arg5 : tensor<f64>
    %5 = stablehlo.broadcast_in_dim %4, dims = [] : (tensor<f64>) -> tensor<32x32xf64>
    %6 = stablehlo.multiply %3, %5 : tensor<32x32xf64>
    %cst_0 = stablehlo.constant dense<1.000000e+00> : tensor<f64>
    %7 = stablehlo.broadcast_in_dim %cst_0, dims = [] : (tensor<f64>) -> tensor<32x32xf64>
    %8 = stablehlo.subtract %6, %7 : tensor<32x32xf64>
    %9 = call @fft(%8) : (tensor<32x32xf64>) -> tensor<32x17xcomplex<f64>>
    %10 = stablehlo.convert %arg3 : (tensor<32x17xf64>) -> tensor<32x17xcomplex<f64>>
    %11 = stablehlo.multiply %9, %10 : tensor<32x17xcomplex<f64>>
    %12 = call @fft_50(%11) : (tensor<32x17xcomplex<f64>>) -> tensor<32x32xf64>
    %13 = stablehlo.convert %arg1 : (tensor<32x1xf64>) -> tensor<32x1xcomplex<f64>>
    %cst_1 = stablehlo.constant dense<(-0.000000e+00,-1.000000e+00)> : tensor<complex<f64>>
    %14 = stablehlo.broadcast_in_dim %cst_1, dims = [] : (tensor<complex<f64>>) -> tensor<32x1xcomplex<f64>>
    %15 = stablehlo.multiply %14, %13 : tensor<32x1xcomplex<f64>>
    %16 = stablehlo.broadcast_in_dim %15, dims = [0, 1] : (tensor<32x1xcomplex<f64>>) -> tensor<32x17xcomplex<f64>>
    %17 = stablehlo.multiply %16, %11 : tensor<32x17xcomplex<f64>>
    %18 = stablehlo.convert %arg2 : (tensor<1x17xf64>) -> tensor<1x17xcomplex<f64>>
    %cst_2 = stablehlo.constant dense<(-0.000000e+00,-1.000000e+00)> : tensor<complex<f64>>
    %19 = stablehlo.broadcast_in_dim %cst_2, dims = [] : (tensor<complex<f64>>) -> tensor<1x17xcomplex<f64>>
    %20 = stablehlo.multiply %19, %18 : tensor<1x17xcomplex<f64>>
    %21 = stablehlo.broadcast_in_dim %20, dims = [0, 1] : (tensor<1x17xcomplex<f64>>) -> tensor<32x17xcomplex<f64>>
    %22 = stablehlo.multiply %21, %11 : tensor<32x17xcomplex<f64>>
    %23 = call @fft_50(%17) : (tensor<32x17xcomplex<f64>>) -> tensor<32x32xf64>
    %24 = call @fft_50(%22) : (tensor<32x17xcomplex<f64>>) -> tensor<32x32xf64>
    return %23, %24, %8, %12 : tensor<32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>, tensor<32x32xf64>
  }
  func.func private @fft(%arg0: tensor<32x32xf64>) -> tensor<32x17xcomplex<f64>> {
    %0 = stablehlo.fft %arg0, type =  RFFT, length = [32, 32] : (tensor<32x32xf64>) -> tensor<32x17xcomplex<f64>>
    return %0 : tensor<32x17xcomplex<f64>>
  }
  func.func private @fft_50(%arg0: tensor<32x17xcomplex<f64>>) -> tensor<32x32xf64> {
    %0 = stablehlo.fft %arg0, type =  IRFFT, length = [32, 32] : (tensor<32x17xcomplex<f64>>) -> tensor<32x32xf64>
    return %0 : tensor<32x32xf64>
  }
  func.func private @advect_1d_vectorized_61(%arg0: tensor<32768x32xf64>, %arg1: tensor<32768xf64>, %arg2: tensor<f64>, %arg3: tensor<f64>, %arg4: tensor<6xi32>) -> tensor<32768x32xf64> {
    %0 = stablehlo.iota dim = 0 : tensor<32xi32>
    %1 = stablehlo.broadcast_in_dim %arg1, dims = [0] : (tensor<32768xf64>) -> tensor<32768x1xf64>
    %2 = stablehlo.convert %arg2 : tensor<f64>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %4 = stablehlo.multiply %1, %3 : tensor<32768x1xf64>
    %5 = stablehlo.convert %arg3 : tensor<f64>
    %6 = stablehlo.broadcast_in_dim %5, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %7 = stablehlo.divide %4, %6 : tensor<32768x1xf64>
    %8 = stablehlo.floor %7 : tensor<32768x1xf64>
    %9 = stablehlo.subtract %7, %8 : tensor<32768x1xf64>
    %cst = stablehlo.constant dense<1.000000e+00> : tensor<f64>
    %10 = stablehlo.broadcast_in_dim %cst, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %11 = stablehlo.subtract %10, %9 : tensor<32768x1xf64>
    %12 = stablehlo.broadcast_in_dim %0, dims = [1] : (tensor<32xi32>) -> tensor<1x32xi32>
    %13 = stablehlo.convert %8 : (tensor<32768x1xf64>) -> tensor<32768x1xi32>
    %14 = stablehlo.broadcast_in_dim %12, dims = [0, 1] : (tensor<1x32xi32>) -> tensor<32768x32xi32>
    %15 = stablehlo.broadcast_in_dim %13, dims = [0, 1] : (tensor<32768x1xi32>) -> tensor<32768x32xi32>
    %16 = stablehlo.subtract %14, %15 : tensor<32768x32xi32>
    %c = stablehlo.constant dense<1> : tensor<i32>
    %17 = stablehlo.broadcast_in_dim %c, dims = [] : (tensor<i32>) -> tensor<32768x32xi32>
    %18 = stablehlo.subtract %16, %17 : tensor<32768x32xi32>
    %19 = stablehlo.broadcast_in_dim %18, dims = [0, 1] : (tensor<32768x32xi32>) -> tensor<32768x32x1xi32>
    %20 = stablehlo.broadcast_in_dim %arg4, dims = [2] : (tensor<6xi32>) -> tensor<1x1x6xi32>
    %21 = stablehlo.broadcast_in_dim %19, dims = [0, 1, 2] : (tensor<32768x32x1xi32>) -> tensor<32768x32x6xi32>
    %22 = stablehlo.broadcast_in_dim %20, dims = [0, 1, 2] : (tensor<1x1x6xi32>) -> tensor<32768x32x6xi32>
    %23 = stablehlo.add %21, %22 : tensor<32768x32x6xi32>
    %c_0 = stablehlo.constant dense<0> : tensor<i32>
    %24 = stablehlo.broadcast_in_dim %c_0, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %25 = stablehlo.compare  GE, %23, %24,  SIGNED : (tensor<32768x32x6xi32>, tensor<32768x32x6xi32>) -> tensor<32768x32x6xi1>
    %c_1 = stablehlo.constant dense<32> : tensor<i32>
    %26 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %27 = stablehlo.compare  LT, %23, %26,  SIGNED : (tensor<32768x32x6xi32>, tensor<32768x32x6xi32>) -> tensor<32768x32x6xi1>
    %28 = stablehlo.and %25, %27 : tensor<32768x32x6xi1>
    %c_2 = stablehlo.constant dense<0> : tensor<i64>
    %c_3 = stablehlo.constant dense<31> : tensor<i64>
    %29 = call @clip(%23, %c_2, %c_3) : (tensor<32768x32x6xi32>, tensor<i64>, tensor<i64>) -> tensor<32768x32x6xi32>
    %30 = stablehlo.iota dim = 0 : tensor<32768xi64>
    %31 = stablehlo.broadcast_in_dim %30, dims = [0] : (tensor<32768xi64>) -> tensor<32768x1x1xi64>
    %c_4 = stablehlo.constant dense<32> : tensor<i64>
    %32 = stablehlo.broadcast_in_dim %c_4, dims = [] : (tensor<i64>) -> tensor<32768x1x1xi64>
    %33 = stablehlo.multiply %31, %32 : tensor<32768x1x1xi64>
    %34 = stablehlo.convert %29 : (tensor<32768x32x6xi32>) -> tensor<32768x32x6xi64>
    %35 = stablehlo.broadcast_in_dim %33, dims = [0, 1, 2] : (tensor<32768x1x1xi64>) -> tensor<32768x32x6xi64>
    %36 = stablehlo.add %35, %34 : tensor<32768x32x6xi64>
    %37 = stablehlo.reshape %arg0 : (tensor<32768x32xf64>) -> tensor<1048576xf64>
    %38 = stablehlo.reshape %36 : (tensor<32768x32x6xi64>) -> tensor<6291456xi64>
    %c_5 = stablehlo.constant dense<0> : tensor<i64>
    %39 = stablehlo.broadcast_in_dim %c_5, dims = [] : (tensor<i64>) -> tensor<6291456xi64>
    %40 = stablehlo.compare  LT, %38, %39,  SIGNED : (tensor<6291456xi64>, tensor<6291456xi64>) -> tensor<6291456xi1>
    %c_6 = stablehlo.constant dense<1048576> : tensor<i64>
    %41 = stablehlo.broadcast_in_dim %c_6, dims = [] : (tensor<i64>) -> tensor<6291456xi64>
    %42 = stablehlo.add %38, %41 : tensor<6291456xi64>
    %43 = stablehlo.select %40, %42, %38 : tensor<6291456xi1>, tensor<6291456xi64>
    %44 = stablehlo.convert %43 : (tensor<6291456xi64>) -> tensor<6291456xi32>
    %45 = stablehlo.broadcast_in_dim %44, dims = [0] : (tensor<6291456xi32>) -> tensor<6291456x1xi32>
    %46 = "stablehlo.gather"(%37, %45) <{dimension_numbers = #stablehlo.gather<collapsed_slice_dims = [0], start_index_map = [0], index_vector_dim = 1>, indices_are_sorted = false, slice_sizes = array<i64: 1>}> : (tensor<1048576xf64>, tensor<6291456x1xi32>) -> tensor<6291456xf64>
    %47 = stablehlo.reshape %46 : (tensor<6291456xf64>) -> tensor<32768x32x6xf64>
    %cst_7 = stablehlo.constant dense<0.000000e+00> : tensor<f64>
    %48 = call @_where_62(%28, %47, %cst_7) : (tensor<32768x32x6xi1>, tensor<32768x32x6xf64>, tensor<f64>) -> tensor<32768x32x6xf64>
    %49 = stablehlo.multiply %11, %11 : tensor<32768x1xf64>
    %50 = stablehlo.multiply %49, %11 : tensor<32768x1xf64>
    %51 = stablehlo.multiply %50, %11 : tensor<32768x1xf64>
    %52 = stablehlo.multiply %51, %11 : tensor<32768x1xf64>
    %cst_8 = stablehlo.constant dense<2.000000e+01> : tensor<f64>
    %53 = stablehlo.broadcast_in_dim %cst_8, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %54 = stablehlo.divide %11, %53 : tensor<32768x1xf64>
    %cst_9 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %55 = stablehlo.broadcast_in_dim %cst_9, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %56 = stablehlo.divide %49, %55 : tensor<32768x1xf64>
    %57 = stablehlo.subtract %54, %56 : tensor<32768x1xf64>
    %cst_10 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %58 = stablehlo.broadcast_in_dim %cst_10, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %59 = stablehlo.divide %50, %58 : tensor<32768x1xf64>
    %60 = stablehlo.subtract %57, %59 : tensor<32768x1xf64>
    %cst_11 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %61 = stablehlo.broadcast_in_dim %cst_11, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %62 = stablehlo.divide %51, %61 : tensor<32768x1xf64>
    %63 = stablehlo.add %60, %62 : tensor<32768x1xf64>
    %cst_12 = stablehlo.constant dense<1.200000e+02> : tensor<f64>
    %64 = stablehlo.broadcast_in_dim %cst_12, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %65 = stablehlo.divide %52, %64 : tensor<32768x1xf64>
    %66 = stablehlo.subtract %63, %65 : tensor<32768x1xf64>
    %cst_13 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %67 = stablehlo.broadcast_in_dim %cst_13, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %68 = stablehlo.divide %11, %67 : tensor<32768x1xf64>
    %69 = stablehlo.negate %68 : tensor<32768x1xf64>
    %cst_14 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %70 = stablehlo.broadcast_in_dim %cst_14, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %71 = stablehlo.multiply %70, %49 : tensor<32768x1xf64>
    %cst_15 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %72 = stablehlo.broadcast_in_dim %cst_15, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %73 = stablehlo.divide %71, %72 : tensor<32768x1xf64>
    %74 = stablehlo.add %69, %73 : tensor<32768x1xf64>
    %cst_16 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %75 = stablehlo.broadcast_in_dim %cst_16, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %76 = stablehlo.divide %50, %75 : tensor<32768x1xf64>
    %77 = stablehlo.subtract %74, %76 : tensor<32768x1xf64>
    %cst_17 = stablehlo.constant dense<6.000000e+00> : tensor<f64>
    %78 = stablehlo.broadcast_in_dim %cst_17, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %79 = stablehlo.divide %51, %78 : tensor<32768x1xf64>
    %80 = stablehlo.subtract %77, %79 : tensor<32768x1xf64>
    %cst_18 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %81 = stablehlo.broadcast_in_dim %cst_18, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %82 = stablehlo.divide %52, %81 : tensor<32768x1xf64>
    %83 = stablehlo.add %80, %82 : tensor<32768x1xf64>
    %cst_19 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %84 = stablehlo.broadcast_in_dim %cst_19, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %85 = stablehlo.divide %11, %84 : tensor<32768x1xf64>
    %cst_20 = stablehlo.constant dense<1.000000e+00> : tensor<f64>
    %86 = stablehlo.broadcast_in_dim %cst_20, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %87 = stablehlo.subtract %86, %85 : tensor<32768x1xf64>
    %cst_21 = stablehlo.constant dense<5.000000e+00> : tensor<f64>
    %88 = stablehlo.broadcast_in_dim %cst_21, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %89 = stablehlo.multiply %88, %49 : tensor<32768x1xf64>
    %cst_22 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %90 = stablehlo.broadcast_in_dim %cst_22, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %91 = stablehlo.divide %89, %90 : tensor<32768x1xf64>
    %92 = stablehlo.subtract %87, %91 : tensor<32768x1xf64>
    %cst_23 = stablehlo.constant dense<5.000000e+00> : tensor<f64>
    %93 = stablehlo.broadcast_in_dim %cst_23, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %94 = stablehlo.multiply %93, %50 : tensor<32768x1xf64>
    %cst_24 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %95 = stablehlo.broadcast_in_dim %cst_24, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %96 = stablehlo.divide %94, %95 : tensor<32768x1xf64>
    %97 = stablehlo.add %92, %96 : tensor<32768x1xf64>
    %cst_25 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %98 = stablehlo.broadcast_in_dim %cst_25, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %99 = stablehlo.divide %51, %98 : tensor<32768x1xf64>
    %100 = stablehlo.add %97, %99 : tensor<32768x1xf64>
    %cst_26 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %101 = stablehlo.broadcast_in_dim %cst_26, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %102 = stablehlo.divide %52, %101 : tensor<32768x1xf64>
    %103 = stablehlo.subtract %100, %102 : tensor<32768x1xf64>
    %cst_27 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %104 = stablehlo.broadcast_in_dim %cst_27, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %105 = stablehlo.multiply %104, %49 : tensor<32768x1xf64>
    %cst_28 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %106 = stablehlo.broadcast_in_dim %cst_28, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %107 = stablehlo.divide %105, %106 : tensor<32768x1xf64>
    %108 = stablehlo.add %11, %107 : tensor<32768x1xf64>
    %cst_29 = stablehlo.constant dense<7.000000e+00> : tensor<f64>
    %109 = stablehlo.broadcast_in_dim %cst_29, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %110 = stablehlo.multiply %109, %50 : tensor<32768x1xf64>
    %cst_30 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %111 = stablehlo.broadcast_in_dim %cst_30, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %112 = stablehlo.divide %110, %111 : tensor<32768x1xf64>
    %113 = stablehlo.subtract %108, %112 : tensor<32768x1xf64>
    %cst_31 = stablehlo.constant dense<6.000000e+00> : tensor<f64>
    %114 = stablehlo.broadcast_in_dim %cst_31, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %115 = stablehlo.divide %51, %114 : tensor<32768x1xf64>
    %116 = stablehlo.subtract %113, %115 : tensor<32768x1xf64>
    %cst_32 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %117 = stablehlo.broadcast_in_dim %cst_32, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %118 = stablehlo.divide %52, %117 : tensor<32768x1xf64>
    %119 = stablehlo.add %116, %118 : tensor<32768x1xf64>
    %cst_33 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %120 = stablehlo.broadcast_in_dim %cst_33, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %121 = stablehlo.divide %11, %120 : tensor<32768x1xf64>
    %122 = stablehlo.negate %121 : tensor<32768x1xf64>
    %cst_34 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %123 = stablehlo.broadcast_in_dim %cst_34, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %124 = stablehlo.divide %49, %123 : tensor<32768x1xf64>
    %125 = stablehlo.subtract %122, %124 : tensor<32768x1xf64>
    %cst_35 = stablehlo.constant dense<7.000000e+00> : tensor<f64>
    %126 = stablehlo.broadcast_in_dim %cst_35, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %127 = stablehlo.multiply %126, %50 : tensor<32768x1xf64>
    %cst_36 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %128 = stablehlo.broadcast_in_dim %cst_36, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %129 = stablehlo.divide %127, %128 : tensor<32768x1xf64>
    %130 = stablehlo.add %125, %129 : tensor<32768x1xf64>
    %cst_37 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %131 = stablehlo.broadcast_in_dim %cst_37, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %132 = stablehlo.divide %51, %131 : tensor<32768x1xf64>
    %133 = stablehlo.add %130, %132 : tensor<32768x1xf64>
    %cst_38 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %134 = stablehlo.broadcast_in_dim %cst_38, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %135 = stablehlo.divide %52, %134 : tensor<32768x1xf64>
    %136 = stablehlo.subtract %133, %135 : tensor<32768x1xf64>
    %cst_39 = stablehlo.constant dense<3.000000e+01> : tensor<f64>
    %137 = stablehlo.broadcast_in_dim %cst_39, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %138 = stablehlo.divide %11, %137 : tensor<32768x1xf64>
    %cst_40 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %139 = stablehlo.broadcast_in_dim %cst_40, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %140 = stablehlo.divide %50, %139 : tensor<32768x1xf64>
    %141 = stablehlo.subtract %138, %140 : tensor<32768x1xf64>
    %cst_41 = stablehlo.constant dense<1.200000e+02> : tensor<f64>
    %142 = stablehlo.broadcast_in_dim %cst_41, dims = [] : (tensor<f64>) -> tensor<32768x1xf64>
    %143 = stablehlo.divide %52, %142 : tensor<32768x1xf64>
    %144 = stablehlo.add %141, %143 : tensor<32768x1xf64>
    %145 = stablehlo.slice %48 [0:32768, 0:32, 0:1] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %146 = stablehlo.reshape %145 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %147 = stablehlo.broadcast_in_dim %66, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %148 = stablehlo.multiply %147, %146 : tensor<32768x32xf64>
    %149 = stablehlo.slice %48 [0:32768, 0:32, 1:2] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %150 = stablehlo.reshape %149 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %151 = stablehlo.broadcast_in_dim %83, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %152 = stablehlo.multiply %151, %150 : tensor<32768x32xf64>
    %153 = stablehlo.add %148, %152 : tensor<32768x32xf64>
    %154 = stablehlo.slice %48 [0:32768, 0:32, 2:3] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %155 = stablehlo.reshape %154 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %156 = stablehlo.broadcast_in_dim %103, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %157 = stablehlo.multiply %156, %155 : tensor<32768x32xf64>
    %158 = stablehlo.add %153, %157 : tensor<32768x32xf64>
    %159 = stablehlo.slice %48 [0:32768, 0:32, 3:4] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %160 = stablehlo.reshape %159 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %161 = stablehlo.broadcast_in_dim %119, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %162 = stablehlo.multiply %161, %160 : tensor<32768x32xf64>
    %163 = stablehlo.add %158, %162 : tensor<32768x32xf64>
    %164 = stablehlo.slice %48 [0:32768, 0:32, 4:5] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %165 = stablehlo.reshape %164 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %166 = stablehlo.broadcast_in_dim %136, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %167 = stablehlo.multiply %166, %165 : tensor<32768x32xf64>
    %168 = stablehlo.add %163, %167 : tensor<32768x32xf64>
    %169 = stablehlo.slice %48 [0:32768, 0:32, 5:6] : (tensor<32768x32x6xf64>) -> tensor<32768x32x1xf64>
    %170 = stablehlo.reshape %169 : (tensor<32768x32x1xf64>) -> tensor<32768x32xf64>
    %171 = stablehlo.broadcast_in_dim %144, dims = [0, 1] : (tensor<32768x1xf64>) -> tensor<32768x32xf64>
    %172 = stablehlo.multiply %171, %170 : tensor<32768x32xf64>
    %173 = stablehlo.add %168, %172 : tensor<32768x32xf64>
    return %173 : tensor<32768x32xf64>
  }
  func.func private @clip(%arg0: tensor<32768x32x6xi32>, %arg1: tensor<i64>, %arg2: tensor<i64>) -> tensor<32768x32x6xi32> {
    %0 = stablehlo.convert %arg1 : (tensor<i64>) -> tensor<i32>
    %1 = stablehlo.broadcast_in_dim %0, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %2 = stablehlo.maximum %1, %arg0 : tensor<32768x32x6xi32>
    %3 = stablehlo.convert %arg2 : (tensor<i64>) -> tensor<i32>
    %4 = stablehlo.broadcast_in_dim %3, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %5 = stablehlo.minimum %4, %2 : tensor<32768x32x6xi32>
    return %5 : tensor<32768x32x6xi32>
  }
  func.func private @_where_62(%arg0: tensor<32768x32x6xi1>, %arg1: tensor<32768x32x6xf64>, %arg2: tensor<f64>) -> tensor<32768x32x6xf64> {
    %0 = stablehlo.convert %arg2 : tensor<f64>
    %1 = stablehlo.broadcast_in_dim %0, dims = [] : (tensor<f64>) -> tensor<32768x32x6xf64>
    %2 = stablehlo.select %arg0, %arg1, %1 : tensor<32768x32x6xi1>, tensor<32768x32x6xf64>
    return %2 : tensor<32768x32x6xf64>
  }
}
