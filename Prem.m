[num,text]=xlsread('PremRecords.xlsx');

A =text(:,1);
i=1;
j=1;
while ~isempty(A)
if strcmpi('StevenGerrard',A(1))
Q=1;
end
x=find(strcmpi(A(1),A));
if length(x)>1.5
Distance(j)=(num(x(end),1)/12)+num(x(end),2)-((num(x(1),1)/12)+num(x(1),2));
Names{j,1}=A{1};
Names{j,2}=Distance(j);
j=j+1;
A(x)=[];
num(x,:)=[];
else
A(1)=[];
num(1,:)=[];
end
end
