def assemble(contenu):
    
    mots = contenu.split()
    registres = {"R1" : "000", "R2" : "001", "R3" : "010", "R4" : "011", "R5" : "100", "R6" : "101", "R7" : "110", "R8" : "111"}
    result = ""
    for i in range(len(mots)):
        #high
        if mots[i] == "FOR":
            contenu_boucle = []
            c = i+2
            while mots[c] != "ENDFOR" :
                contenu_boucle.append(mots[c])
                c += 1 
            contenu_boucle = " ".join(contenu_boucle)
            boucle_assemblage = assemble(contenu_boucle)
            for i in range(int(mots[i+1])-1):
                result += boucle_assemblage
            
        #format0
        elif mots[i] == "ADD":
            result += "00001"
            result += registres[mots[i+1]]
            result += registres[mots[i+2]]
            result += registres[mots[i+3]]
            result += "00"
        elif mots[i] == "SUB":
            result += "00010"
            result += registres[mots[i+1]]
            result += registres[mots[i+2]]
            result += registres[mots[i+3]]
            result += "00"
        elif mots[i] == "SUBIF":
            result += "00111000"
            result += registres[mots[i+1]]
            result += registres[mots[i+2]]
            result += "00"
        elif mots[i] == "RSHIFT":
            result += "00011"
            result += registres[mots[i+1]]
            result += registres[mots[i+2]]
            result += registres[mots[i+3]]
            result += "00"
        elif mots[i] == "LSHIFT":
            result += "0010O"
            result += registres[mots[i+1]]
            result += registres[mots[i+2]]
            result += registres[mots[i+3]]
            result += "00"
        elif mots[i] == "XOR":
            result += "00101"
            result += registres[mots[i+1]]
            result += registres[mots[i+2]]
            result += registres[mots[i+3]]
            result += "00"
        elif mots[i] == "NOP":
            result += "0000000000000000"
        #format1
        elif mots[i] == "MOV":
            result += "01000"
            result += registres[mots[i+1]]
            result += int_to_signed(int(mots[i+2]))
        elif mots[i] == "JMP":
            result += "01001000"
            result += int_to_signed(int(mots[i+1]))
        elif mots[i] == "JMPIF":
            result += "01010"
            if mots[i+1] == "=":
                result += "000"
                result += int_to_signed(int(mots[i+2]))
            elif mots[i+1] == "<" : 
                result += "001"
                result += int_to_signed(int(mots[i+2]))
            
        
        else :
            pass
    return result

def int_to_signed(int):
    result = ""
    if 127<int or int < -128 : 
        return "erreur nombre pas dans l'intervalle"    
    if int < 0 : 
        int = int + 256
    for i in range(8):
        if int - 2**(7-i) >=  0 :
            result += "1"
            int -= 2**(7-i)
        else : 
            result += "0"
    return result



with open("code.txt", "r", encoding="utf-8") as f:
        contenu = f.read()

source_code = assemble(contenu)
print(source_code)

def bin_to_vhdl_rom(bin_str):
    bin_str = bin_str.replace(" ", "").replace("\n", "")

    if len(bin_str) % 16 != 0:
        raise ValueError("La longueur du programme n'est pas multiple de 16 bits")

    instructions = [
        bin_str[i:i+16] for i in range(0, len(bin_str), 16)
    ]

    print("constant DATA_ROM : rom_array := (")
    for addr, instr in enumerate(instructions):
        print(f'    {addr} => "{instr}",')
    print('    others => "0000000000000000"')
    print(");")


bin_to_vhdl_rom(source_code)