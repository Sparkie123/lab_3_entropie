text = fileread("fisier_referinta.txt");
text_binar = dec2bin(text);
text_binar = text_binar(1:end,7:end);


dict_aparitii = dictionary(text_binar, zeros(46830, 1));



for i = 1:length(text_binar)
    dict_aparitii(text_binar(i, 1:end)) = dict_aparitii(text_binar(i, 1:end)) + 1;
end

dict_prob = dict_aparitii;
keys_aparitii = keys(dict_aparitii);

for i  = 1:dict_aparitii.numEntries
    nr_char = length(text_binar);
    dict_prob(keys_aparitii(i)) = dict_prob(keys_aparitii(i)) / nr_char;
end

figure
text_decimal = bin2dec(text_binar);
histogram(text_decimal, 256)


% ENTROPIA

values_prob = values(dict_prob);

H_text = 0;
for i = 1:dict_prob.numEntries
    H_text = H_text + (values_prob(i) * log2(1/values_prob(i)));
end

%fprintf("Entropia textului este %f", H_text);



text_verificare = fileread("text_verificare.txt");
text_verificare = dec2bin(text_verificare);


date_impartire = [];
for i = 1:length(text_verificare)
        
    date_impartire = [date_impartire, text_verificare(i, 1:end)];
        
end

date_impartire = double(date_impartire) - 48;

