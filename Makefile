# ===== 可変 =====
TOP    = top
SRC    = src/knight-rider.v
CST    = src/knight-rider.cst
DEVICE = GW1NR-LV9QN88PC6/I5
FAMILY = GW1N-9C
BOARD  = tangnano9k

all: knight-rider.fs

# 1. 論理合成
knight-rider.json: $(SRC)
	yosys -p "read_verilog $(SRC); synth_gowin -top $(TOP); write_json knight-rider.json"

# 2. 配置配線
pnr.json: knight-rider.json $(CST)
	nextpnr-himbaechel --json knight-rider.json --write pnr.json \
		--device $(DEVICE) --vopt family=$(FAMILY) --vopt cst=$(CST)

# 3. ビットストリーム生成
knight-rider.fs: pnr.json
	gowin_pack -d $(FAMILY) -o knight-rider.fs pnr.json

# 書き込み(SRAM、電源切ると消える)
prog: knight-rider.fs
	openFPGALoader -b $(BOARD) knight-rider.fs

# フラッシュに焼く(電源切っても残る)
flash: knight-rider.fs
	openFPGALoader -b $(BOARD) -f knight-rider.fs

# ゴミばいばい
clean:
	rm -f knight-rider.json pnr.json knight-rider.fs
