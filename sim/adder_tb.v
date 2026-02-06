`timescale 1ns/1ps

module adder_tb;
    reg [3:0] a, b;
    wire [4:0] sum;
    
    // 实例化设计
    adder uut (
        .a(a),
        .b(b),
        .sum(sum)
    );
    
    // 生成波形文件
    initial begin
        $dumpfile("sim/adder_tb.vcd");
        $dumpvars(0, adder_tb);
    end
    
    // 测试序列
    initial begin
        // 初始化
  chcp 65001     a = 0;
        b = 0;
        #10;
        
        // 测试1: 2 + 3 = 5
        a = 4'd2;
        b = 4'd3;
        #10;
        $display("测试1: %d + %d = %d", a, b, sum);
        
        // 测试2: 15 + 1 = 16
        a = 4'b1111;
        b = 4'b0001;
        #10;
        $display("测试2: %d + %d = %d", a, b, sum);
        
        // 测试3: 8 + 8 = 16
        a = 4'b1000;
        b = 4'b1000;
        #10;
        $display("测试3: %d + %d = %d", a, b, sum);
        
        // 测试4: 最大值测试
        a = 4'b1111;
        b = 4'b1111;
        #10;
        $display("测试4: %d + %d = %d", a, b, sum);
        
        $display("\n======= 所有测试完成 =======");
        $display("时间: %0t ns", $time);
        $finish;
    end
    
    // 可选：添加监视器
    initial begin
        $monitor("时间: %0t ns, a = %d, b = %d, sum = %d", 
                 $time, a, b, sum);
    end
endmodule