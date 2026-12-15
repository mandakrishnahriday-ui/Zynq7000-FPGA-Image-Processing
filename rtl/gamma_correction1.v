`timescale 1ns / 1ps

module gamma_correction1(
    input  [7:0] pixil_in,
    output reg [7:0] pixil_out
);

    always @(*) begin
        case (pixil_in)

            8'd0:   pixil_out = 8'd0;
            8'd1:   pixil_out = 8'd3;
            8'd2:   pixil_out = 8'd5;
            8'd3:   pixil_out = 8'd7;
            8'd4:   pixil_out = 8'd9;
            8'd5:   pixil_out = 8'd11;
            8'd6:   pixil_out = 8'd13;
            8'd7:   pixil_out = 8'd14;
            8'd8:   pixil_out = 8'd16;
            8'd9:   pixil_out = 8'd18;
            8'd10:  pixil_out = 8'd19;
            8'd11:  pixil_out = 8'd21;
            8'd12:  pixil_out = 8'd22;
            8'd13:  pixil_out = 8'd24;
            8'd14:  pixil_out = 8'd25;
            8'd15:  pixil_out = 8'd26;

            8'd16:  pixil_out = 8'd28;
            8'd17:  pixil_out = 8'd29;
            8'd18:  pixil_out = 8'd31;
            8'd19:  pixil_out = 8'd32;
            8'd20:  pixil_out = 8'd33;
            8'd21:  pixil_out = 8'd35;
            8'd22:  pixil_out = 8'd36;
            8'd23:  pixil_out = 8'd37;
            8'd24:  pixil_out = 8'd39;
            8'd25:  pixil_out = 8'd40;
            8'd26:  pixil_out = 8'd41;
            8'd27:  pixil_out = 8'd42;
            8'd28:  pixil_out = 8'd44;
            8'd29:  pixil_out = 8'd45;
            8'd30:  pixil_out = 8'd46;
            8'd31:  pixil_out = 8'd47;

            8'd32:  pixil_out = 8'd48;
            8'd33:  pixil_out = 8'd50;
            8'd34:  pixil_out = 8'd51;
            8'd35:  pixil_out = 8'd52;
            8'd36:  pixil_out = 8'd53;
            8'd37:  pixil_out = 8'd54;
            8'd38:  pixil_out = 8'd56;
            8'd39:  pixil_out = 8'd57;
            8'd40:  pixil_out = 8'd58;
            8'd41:  pixil_out = 8'd59;
            8'd42:  pixil_out = 8'd60;
            8'd43:  pixil_out = 8'd61;
            8'd44:  pixil_out = 8'd63;
            8'd45:  pixil_out = 8'd64;
            8'd46:  pixil_out = 8'd65;
            8'd47:  pixil_out = 8'd66;

            8'd48:  pixil_out = 8'd67;
            8'd49:  pixil_out = 8'd68;
            8'd50:  pixil_out = 8'd69;
            8'd51:  pixil_out = 8'd70;
            8'd52:  pixil_out = 8'd71;
            8'd53:  pixil_out = 8'd73;
            8'd54:  pixil_out = 8'd74;
            8'd55:  pixil_out = 8'd75;
            8'd56:  pixil_out = 8'd76;
            8'd57:  pixil_out = 8'd77;
            8'd58:  pixil_out = 8'd78;
            8'd59:  pixil_out = 8'd79;
            8'd60:  pixil_out = 8'd80;
            8'd61:  pixil_out = 8'd81;
            8'd62:  pixil_out = 8'd82;
            8'd63:  pixil_out = 8'd83;

            8'd64:  pixil_out = 8'd84;
            8'd65:  pixil_out = 8'd85;
            8'd66:  pixil_out = 8'd86;
            8'd67:  pixil_out = 8'd88;
            8'd68:  pixil_out = 8'd89;
            8'd69:  pixil_out = 8'd90;
            8'd70:  pixil_out = 8'd91;
            8'd71:  pixil_out = 8'd92;
            8'd72:  pixil_out = 8'd93;
            8'd73:  pixil_out = 8'd94;
            8'd74:  pixil_out = 8'd95;
            8'd75:  pixil_out = 8'd96;
            8'd76:  pixil_out = 8'd97;
            8'd77:  pixil_out = 8'd98;
            8'd78:  pixil_out = 8'd99;
            8'd79:  pixil_out = 8'd100;

            8'd80:  pixil_out = 8'd101;
            8'd81:  pixil_out = 8'd102;
            8'd82:  pixil_out = 8'd103;
            8'd83:  pixil_out = 8'd104;
            8'd84:  pixil_out = 8'd105;
            8'd85:  pixil_out = 8'd106;
            8'd86:  pixil_out = 8'd107;
            8'd87:  pixil_out = 8'd108;
            8'd88:  pixil_out = 8'd109;
            8'd89:  pixil_out = 8'd110;
            8'd90:  pixil_out = 8'd111;
            8'd91:  pixil_out = 8'd112;
            8'd92:  pixil_out = 8'd113;
            8'd93:  pixil_out = 8'd114;
            8'd94:  pixil_out = 8'd115;
            8'd95:  pixil_out = 8'd116;

            8'd96:  pixil_out = 8'd117;
            8'd97:  pixil_out = 8'd118;
            8'd98:  pixil_out = 8'd119;
            8'd99:  pixil_out = 8'd120;
            8'd100: pixil_out = 8'd121;
            8'd101: pixil_out = 8'd122;
            8'd102: pixil_out = 8'd123;
            8'd103: pixil_out = 8'd123;
            8'd104: pixil_out = 8'd124;
            8'd105: pixil_out = 8'd125;
            8'd106: pixil_out = 8'd126;
            8'd107: pixil_out = 8'd127;
            8'd108: pixil_out = 8'd128;
            8'd109: pixil_out = 8'd129;
            8'd110: pixil_out = 8'd130;
            8'd111: pixil_out = 8'd131;

            8'd112: pixil_out = 8'd132;
            8'd113: pixil_out = 8'd133;
            8'd114: pixil_out = 8'd134;
            8'd115: pixil_out = 8'd135;
            8'd116: pixil_out = 8'd136;
            8'd117: pixil_out = 8'd137;
            8'd118: pixil_out = 8'd138;
            8'd119: pixil_out = 8'd139;
            8'd120: pixil_out = 8'd140;
            8'd121: pixil_out = 8'd140;
            8'd122: pixil_out = 8'd141;
            8'd123: pixil_out = 8'd142;
            8'd124: pixil_out = 8'd143;
            8'd125: pixil_out = 8'd144;
            8'd126: pixil_out = 8'd145;
            8'd127: pixil_out = 8'd146;

            8'd128: pixil_out = 8'd147;
            8'd129: pixil_out = 8'd148;
            8'd130: pixil_out = 8'd149;
            8'd131: pixil_out = 8'd150;
            8'd132: pixil_out = 8'd151;
            8'd133: pixil_out = 8'd151;
            8'd134: pixil_out = 8'd152;
            8'd135: pixil_out = 8'd153;
            8'd136: pixil_out = 8'd154;
            8'd137: pixil_out = 8'd155;
            8'd138: pixil_out = 8'd156;
            8'd139: pixil_out = 8'd157;
            8'd140: pixil_out = 8'd158;
            8'd141: pixil_out = 8'd159;
            8'd142: pixil_out = 8'd160;
            8'd143: pixil_out = 8'd161;

            8'd144: pixil_out = 8'd161;
            8'd145: pixil_out = 8'd162;
            8'd146: pixil_out = 8'd163;
            8'd147: pixil_out = 8'd164;
            8'd148: pixil_out = 8'd165;
            8'd149: pixil_out = 8'd166;
            8'd150: pixil_out = 8'd167;
            8'd151: pixil_out = 8'd168;
            8'd152: pixil_out = 8'd169;
            8'd153: pixil_out = 8'd169;
            8'd154: pixil_out = 8'd170;
            8'd155: pixil_out = 8'd171;
            8'd156: pixil_out = 8'd172;
            8'd157: pixil_out = 8'd173;
            8'd158: pixil_out = 8'd174;
            8'd159: pixil_out = 8'd175;

            8'd160: pixil_out = 8'd176;
            8'd161: pixil_out = 8'd177;
            8'd162: pixil_out = 8'd177;
            8'd163: pixil_out = 8'd178;
            8'd164: pixil_out = 8'd179;
            8'd165: pixil_out = 8'd180;
            8'd166: pixil_out = 8'd181;
            8'd167: pixil_out = 8'd182;
            8'd168: pixil_out = 8'd183;
            8'd169: pixil_out = 8'd183;
            8'd170: pixil_out = 8'd184;
            8'd171: pixil_out = 8'd185;
            8'd172: pixil_out = 8'd186;
            8'd173: pixil_out = 8'd187;
            8'd174: pixil_out = 8'd188;
            8'd175: pixil_out = 8'd189;

            8'd176: pixil_out = 8'd190;
            8'd177: pixil_out = 8'd190;
            8'd178: pixil_out = 8'd191;
            8'd179: pixil_out = 8'd192;
            8'd180: pixil_out = 8'd193;
            8'd181: pixil_out = 8'd194;
            8'd182: pixil_out = 8'd195;
            8'd183: pixil_out = 8'd196;
            8'd184: pixil_out = 8'd196;
            8'd185: pixil_out = 8'd197;
            8'd186: pixil_out = 8'd198;
            8'd187: pixil_out = 8'd199;
            8'd188: pixil_out = 8'd200;
            8'd189: pixil_out = 8'd201;
            8'd190: pixil_out = 8'd202;
            8'd191: pixil_out = 8'd202;

            8'd192: pixil_out = 8'd203;
            8'd193: pixil_out = 8'd204;
            8'd194: pixil_out = 8'd205;
            8'd195: pixil_out = 8'd206;
            8'd196: pixil_out = 8'd207;
            8'd197: pixil_out = 8'd207;
            8'd198: pixil_out = 8'd208;
            8'd199: pixil_out = 8'd209;
            8'd200: pixil_out = 8'd210;
            8'd201: pixil_out = 8'd211;
            8'd202: pixil_out = 8'd212;
            8'd203: pixil_out = 8'd212;
            8'd204: pixil_out = 8'd213;
            8'd205: pixil_out = 8'd214;
            8'd206: pixil_out = 8'd215;
            8'd207: pixil_out = 8'd216;

            8'd208: pixil_out = 8'd217;
            8'd209: pixil_out = 8'd217;
            8'd210: pixil_out = 8'd218;
            8'd211: pixil_out = 8'd219;
            8'd212: pixil_out = 8'd220;
            8'd213: pixil_out = 8'd221;
            8'd214: pixil_out = 8'd222;
            8'd215: pixil_out = 8'd222;
            8'd216: pixil_out = 8'd223;
            8'd217: pixil_out = 8'd224;
            8'd218: pixil_out = 8'd225;
            8'd219: pixil_out = 8'd226;
            8'd220: pixil_out = 8'd227;
            8'd221: pixil_out = 8'd227;
            8'd222: pixil_out = 8'd228;
            8'd223: pixil_out = 8'd229;

            8'd224: pixil_out = 8'd230;
            8'd225: pixil_out = 8'd231;
            8'd226: pixil_out = 8'd232;
            8'd227: pixil_out = 8'd232;
            8'd228: pixil_out = 8'd233;
            8'd229: pixil_out = 8'd234;
            8'd230: pixil_out = 8'd235;
            8'd231: pixil_out = 8'd236;
            8'd232: pixil_out = 8'd236;
            8'd233: pixil_out = 8'd237;
            8'd234: pixil_out = 8'd238;
            8'd235: pixil_out = 8'd239;
            8'd236: pixil_out = 8'd240;
            8'd237: pixil_out = 8'd240;
            8'd238: pixil_out = 8'd241;
            8'd239: pixil_out = 8'd242;

            8'd240: pixil_out = 8'd243;
            8'd241: pixil_out = 8'd244;
            8'd242: pixil_out = 8'd245;
            8'd243: pixil_out = 8'd245;
            8'd244: pixil_out = 8'd246;
            8'd245: pixil_out = 8'd247;
            8'd246: pixil_out = 8'd248;
            8'd247: pixil_out = 8'd249;
            8'd248: pixil_out = 8'd249;
            8'd249: pixil_out = 8'd250;
            8'd250: pixil_out = 8'd251;
            8'd251: pixil_out = 8'd252;
            8'd252: pixil_out = 8'd253;
            8'd253: pixil_out = 8'd253;
            8'd254: pixil_out = 8'd254;
            8'd255: pixil_out = 8'd255;

            default: pixil_out = 8'd0;

        endcase
    end

endmodule
