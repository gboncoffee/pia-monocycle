V = iverilog
SRC = .

pia: $(SRC)/branch_unit.v $(SRC)/decoder.v $(SRC)/memory.v $(SRC)/next_pc.v $(SRC)/pia.v $(SRC)/register_bank.v $(SRC)/ula.v
	$(V) -I$(SRC) -o $@ $^

%: $(SRC)/%.v $(SRC)/%_TB.v
	$(V) -I$(SRC) -o $@ $^
