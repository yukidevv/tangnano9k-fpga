// ナイトライダー

module top (
  input        clk,      // 27 MHz
  output [5:0] led       // 6個のLED（アクティブロー）
);
reg [20:0] counter = 0;
reg[2:0] pos = 0;
reg[0:0] dir = 0; //正方向/負方向

always @(posedge clk) begin
  counter <= counter + 1'b1;
  if (counter == 0) begin
    if (dir == 0 ) begin //正方向でラストならば
      if (pos == 5) begin 
        pos <= pos - 1;
        dir <= 1; 
      end else pos <= pos + 1;
    end else begin //負方向でラストならば
      if (pos == 0 ) begin
        pos <= pos + 1; 
        dir <= 0;
      end
      else begin pos <= pos -1; end
    end
  end
end

assign led = ~(6'b1 << pos);
endmodule
