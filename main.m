jsonText = fileread('A2_aa.json');
data = jsondecode(jsonText);

for i = 1:length(data)

if length(data(i).battles) ~= 4
    data(i).time = NaN;
else
count_asw = 0;

count_shelling = 0;

count_otorp = 0;

count_ctorp = 0;

% count asw attacks
for j = [1,3,4]
    % node j oasw
    try
        count_asw = count_asw + length(data(i).battles(j).data.api_opening_taisen.api_cl_list);
    end
    % node j sasw
    try
        count_asw = count_asw + length(data(i).battles(j).data.api_hougeki1.api_cl_list);
    end
end

% count shelling attacks
j = 2;
count_shelling = count_shelling + length(data(i).battles(j).data.api_hougeki1.api_cl_list);

% count otorps
for j = [1,3,4]
    try
        data(i).battles(j).data.api_hougeki1;
        count_otorp = count_otorp + 1;
    end
end
% node 2 always has otorp
count_otorp = count_otorp + 1;

% count ctorps
j=2;
try
    data(i).battles(j).data.api_raigeki;
    count_ctorp = count_ctorp + 1;
end

data(i).asw = count_asw;
data(i).shell = count_shelling;
data(i).otorp = count_otorp;
data(i).ctorp = count_ctorp;

data(i).time =  223.8 + 2.7*(count_asw - 12) + 5.3*(count_ctorp - 0) + 1.7*(count_shelling - 5) + 3.5*(count_otorp - 1);

end

end


nnancount = 0;
timesum = 0;
for i = 1:length(data)
    if isnan(data(i).time)
        %
    else
        timesum = timesum + data(i).time;
        nnancount = nnancount + 1;
    end
end

runtime_avg = timesum/nnancount


ctorpcut = 0;
for i = 1:length(data)
    if data(i).ctorp == 0
        ctorpcut = ctorpcut + 1;
    end
end


aswcount = 0;
for i = 1:length(data)
    aswcount = aswcount + data(i).asw;
end

shellcount = 0;
for i = 1:length(data)
    shellcount = shellcount + data(i).shell;
end