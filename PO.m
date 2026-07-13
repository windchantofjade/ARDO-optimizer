% PO 政治优化器，2020
function [Leader_score,Leader_pos,Convergence_curve]=PO(SearchAgents_no,Max_iter,lb,ub,dim,fobj)
% initialize position vector and score for the leader
Leader_pos=zeros(1,dim);
Leader_score=inf; %change this to -inf for maximization problems
areas=10;
parties=5;
lambda=1;
%Initialize the positions of search agents
Positions=initialization(SearchAgents_no,dim,ub,lb);
auxPositions = Positions;
prevPositions = Positions;
Convergence_curve=zeros(1,Max_iter);
fitness=zeros(SearchAgents_no, 1);

%Running phases for initializations
%Election;   %Run election phase
for i=1:size(Positions,1)
	% Return back the search agents that go beyond the boundaries of the search space
 	Flag4ub=Positions(i,:)>ub;
 	Flag4lb=Positions(i,:)<lb;
 	Positions(i,:)=(Positions(i,:).*(~(Flag4ub+Flag4lb)))+ub.*Flag4ub+lb.*Flag4lb;
       
	%Calculate objective function for each search agent
	fitness(i,1)=fobj(Positions(i,:));
        
	%Update the leader
    if fitness(i,1)<Leader_score % Change this to > for maximization problem
        Leader_score=fitness(i,1); 
        Leader_pos=Positions(i,:);
    end        
end
auxFitness = fitness;
prevFitness = fitness;
%GovernmentFormation;
aWinnerInd=zeros(areas,1);   %Indices of area winners in x
aWinners = zeros(areas,dim); %Area winners are stored separately
for a = 1:areas
	[aWinnerFitness,aWinnerParty]=min(fitness(a:areas:SearchAgents_no));
	aWinnerInd(a,1) = (aWinnerParty-1) * areas + a;
    aWinners(a,:) = Positions(aWinnerInd(a,1),:);
end    

%Finding party leaders
pLeaderInd=zeros(parties,1);    %Indices of party leaders in x
pLeaders = zeros(parties,dim);  %Positions of party leaders in x
for p = 1:parties
	pStIndex = (p-1) * areas + 1;
	pEndIndex = pStIndex + areas - 1;
	[partyLeaderFitness,leadIndex]=min(fitness(pStIndex:pEndIndex)); 
	pLeaderInd(p,1) = (pStIndex - 1) + leadIndex; %Indexof party leader
    pLeaders(p,:) = Positions(pLeaderInd(p,1),:);
end
t=0;% Loop counter
while t<Max_iter
    prevFitness = auxFitness;
    prevPositions = auxPositions;
    auxFitness = fitness;
    auxPositions = Positions;

    %ElectionCampaign;
    for whichMethod = 1:2
        for a = 1:areas
            for p = 1:parties
                i = (p-1)*areas + a; %index of member
            
                for j=1:dim
                    if whichMethod == 1         %position-updating w.r.t party leader
                        center = pLeaders(p,j);
                    elseif whichMethod == 2     %position-updating w.r.t area winner
                        center = aWinners(a,j);
                    end
                
                    %Cases of Eq. 9 in paper
                    if prevFitness(i) >= fitness(i) 
                        if (prevPositions(i,j) <= Positions(i,j) && Positions(i,j) <= center) ...
                                || (prevPositions(i,j) >= Positions(i,j) && Positions(i,j) >= center)
                        
                            radius = center - Positions(i,j); 
                            Positions(i,j) = center + rand() * radius;
                        elseif (prevPositions(i,j) <= Positions(i,j) && Positions(i,j) >= center && center >= prevPositions(i,j)) ...
                                || (prevPositions(i,j) >= Positions(i,j) && Positions(i,j) <= center && center <= prevPositions(i,j))
                        
                            radius = abs(Positions(i,j) - center);
                            Positions(i,j) = center + (2*rand()-1) * radius;
                        elseif (prevPositions(i,j) <= Positions(i,j) && Positions(i,j) >= center && center <= prevPositions(i,j)) ...
                                || (prevPositions(i,j) >= Positions(i,j) && Positions(i,j) <= center && center >= prevPositions(i,j))
                        
                            radius = abs(prevPositions(i,j) - center);
                            Positions(i,j) = center + (2*rand()-1) * radius;
                        end
                    
                    %Cases of Eq. 10 in paper
                    elseif prevFitness(i) < fitness(i) 
                        if (prevPositions(i,j) <= Positions(i,j) && Positions(i,j) <= center) ...
                                || (prevPositions(i,j) >= Positions(i,j) && Positions(i,j) >= center)
                        
                        
                            radius = abs(Positions(i,j) - center);
                            Positions(i,j) = center + (2*rand()-1) * radius;
                        elseif (prevPositions(i,j) <= Positions(i,j) && Positions(i,j) >= center && center >= prevPositions(i,j)) ...
                                || (prevPositions(i,j) >= Positions(i,j) && Positions(i,j) <= center && center <= prevPositions(i,j))
                    
                            radius = Positions(i,j) - prevPositions(i,j);
                            Positions(i,j) = prevPositions(i,j) + rand() * radius;
                        elseif (prevPositions(i,j) <= Positions(i,j) && Positions(i,j) >= center && center <= prevPositions(i,j)) ...
                                || (prevPositions(i,j) >= Positions(i,j) && Positions(i,j) <= center && center >= prevPositions(i,j))
                
                            center2 = prevPositions(i,j);
                            radius = abs(center - center2);
                            Positions(i,j) = center + (2*rand()-1) * radius;
                        end
                    end
                
                end
            end
        end
    end
    %PartySwitching;
    psr = (1-t*((1)/Max_iter)) * lambda;

    for p=1:parties
        for a=1:areas
            fromPInd = (p-1)*areas + a;
            if rand() < psr
                %Selecting a party other than current where want to send the
                %member
                toParty = randi(parties);
                while(toParty == p)
                    toParty = randi(parties);
                end
                
                %Deciding member in TO party
                 toPStInd = (toParty-1) * areas + 1;
                 toPEndIndex = toPStInd + areas - 1;
                 [~,toPLeastFit] = max(fitness(toPStInd:toPEndIndex));
                 toPInd = toPStInd + toPLeastFit-1;
                
                
                %Deciding what to do with member in FROM party and switching
                fromPInd = (p-1)*areas + a;
                temp = Positions(toPInd,:);
                Positions(toPInd,:) = Positions(fromPInd);
                Positions(fromPInd,:)=temp;
                    
                temp = fitness(toPInd);
                fitness(toPInd) = fitness(fromPInd);
                fitness(fromPInd) = temp;
            end
        end
    end
    %Election;
    for i=1:size(Positions,1)
	% Return back the search agents that go beyond the boundaries of the search space
 	Flag4ub=Positions(i,:)>ub;
 	Flag4lb=Positions(i,:)<lb;
 	Positions(i,:)=(Positions(i,:).*(~(Flag4ub+Flag4lb)))+ub.*Flag4ub+lb.*Flag4lb;
       
	%Calculate objective function for each search agent
	fitness(i,1)=fobj(Positions(i,:));
        
	%Update the leader
    if fitness(i,1)<Leader_score % Change this to > for maximization problem
        Leader_score=fitness(i,1); 
        Leader_pos=Positions(i,:);
    end        
    end
    %GovernmentFormation;
    aWinnerInd=zeros(areas,1);   %Indices of area winners in x
    aWinners = zeros(areas,dim); %Area winners are stored separately
    for a = 1:areas
	    [aWinnerFitness,aWinnerParty]=min(fitness(a:areas:SearchAgents_no));
	    aWinnerInd(a,1) = (aWinnerParty-1) * areas + a;
        aWinners(a,:) = Positions(aWinnerInd(a,1),:);
    end    
    
    %Finding party leaders
    pLeaderInd=zeros(parties,1);    %Indices of party leaders in x
    pLeaders = zeros(parties,dim);  %Positions of party leaders in x
    for p = 1:parties
	    pStIndex = (p-1) * areas + 1;
	    pEndIndex = pStIndex + areas - 1;
	    [partyLeaderFitness,leadIndex]=min(fitness(pStIndex:pEndIndex)); 
	    pLeaderInd(p,1) = (pStIndex - 1) + leadIndex; %Indexof party leader
        pLeaders(p,:) = Positions(pLeaderInd(p,1),:);
    end
    %Parliamentarism;
    for a=1:areas
        newAWinner = aWinners(a,:);
        i = aWinnerInd(a);    
        
        toa = randi(areas);
        while(toa == a)
            toa = randi(areas);
        end
	    toAWinner = aWinners(toa,:);
        for j = 1:dim
            distance = abs(toAWinner(1,j) - newAWinner(1,j));
            newAWinner(1,j) = toAWinner(1,j) + (2*rand()-1) * distance;
        end
        newAWFitness=fobj(newAWinner(1,:));
        
	    %Replace only if improves
	    if newAWFitness < fitness(i) 
            Positions(i,:) = newAWinner(1,:);
            fitness(i) = newAWFitness;
            aWinners(a,:) = newAWinner(1,:);
	    end
    end    
    t=t+1;
    Convergence_curve(t)=Leader_score;
    [t Leader_score];
end
end

function Positions=initialization(SearchAgents_no,dim,ub,lb)
Boundary_no= size(ub,2); % numnber of boundaries, bounds are vector
Positions = zeros(SearchAgents_no,dim); %Declaration

% If each variable has a different lb and ub
if Boundary_no>1
    for i=1:dim
        ub_i=ub(i);
        lb_i=lb(i);
        Positions(:,i)=rand(SearchAgents_no,1).*(ub_i-lb_i)+lb_i;
    end
end

% If the boundaries of all variables are equal and user enter a signle
% number for both ub and lb
if Boundary_no==1
    Positions=rand(SearchAgents_no,dim).*(ub-lb)+lb;
end
end

