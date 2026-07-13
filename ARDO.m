function [best_score,best_pos,history,cncc_history] = ARDO(N,Max_iter,lb,ub,D,fobj)
alpha = (ub-lb)*0.02;
beta = 1.5;
sigma_u = (gamma(1+beta)*sin(pi*beta/2)/(gamma((1+beta)/2)*beta*2^((beta-1)/2)))^(1/beta);
sigma_v = 1;
sigma = 0.01;
tr = 0.9;
c_up = 0.1;
c_down = 0.5;
c1=0.3;
c2=0.4;

% init pop.
X=lb+(ub-lb).*rand(N,D);
F=inf(N,1);
for i=1:N
    F(i) = fobj(X(i,:));
end
[best_score, ibest] = min(F);
best_pos = X(ibest,:);
past_f = best_score;

history = zeros(Max_iter,1);
cncc_history = zeros(Max_iter,7);

for iter=1:Max_iter
    count_co = 0;
    count_ex = 0;
    count_pi = 0;
    count_a = 0;
    count_b = 0;
    count_c = 0;
    [~,ind]=sort(F);
    fr = (1-iter/Max_iter)^3*exp(-5*(iter/Max_iter));
    % calc v_crowd
    adjacency_matrix = zeros(N,N);
    for m = 1:N
        for n = 1:N
            adjacency_matrix(m,n) = exp(-(F(m)-F(n))^2/(sigma*best_score)^2);
        end
    end
    eigenvalues = eig(adjacency_matrix);
    spectral_radius = max(abs(eigenvalues));
    v_crowd = spectral_radius/N;
    for i=1:N
        % pioneers
        if find(i==ind)<= c1*N
            count_pi=count_pi+1;
            u = normrnd(0,sigma_u,1,D);
            v = normrnd(0,sigma_v,1,D);
            step = u./(abs(v).^(1/beta));
            newE = X(i,:) + alpha .* step;
            % evaluate
            flagub=newE>ub;
            flaglb=newE<lb;
            newE(flagub)=(X(i,flagub)+ub(flagub))/2;
            newE(flaglb)=(X(i,flaglb)+lb(flaglb))/2;
            newf = fobj(newE);
            if newf<=F(i)
                F(i)=newf;
                X(i,:)=newE; 
                if F(i)<=best_score
                    best_score=F(i);
                    best_pos=X(i,:);
                    count_a=count_a+1;
                end
            end
        % coordinators
        elseif find(i==ind)<= (c1+c2)*N
            count_co=count_co+1;
            r_ae = find(i==ind);
            R = X(ind(randi([1,r_ae])),:);
            L = X(ind(randi([r_ae,N])),:);
            E1 = X(ind(randi([1,N])),:);
            u = rand(1,D) > tr;
            ri = u.*random('Normal', zeros(1,D), fr*(ub-lb));
            if rand>v_crowd
                newE=X(i,:)+rand(1,D).*(E1-X(i,:))+ri;
            else
                newE=X(i,:)+rand(1,D).*(R-L)+ri;
            end
            % evaluate
            flagub=newE>ub;
            flaglb=newE<lb;
            newE(flagub)=(X(i,flagub)+ub(flagub))/2;
            newE(flaglb)=(X(i,flaglb)+lb(flaglb))/2;
            newf = fobj(newE);
            if newf<=F(i)
                F(i)=newf;
                X(i,:)=newE; 
                if F(i)<=best_score
                    best_score=F(i);
                    best_pos=X(i,:);
                    count_b=count_b+1;
                end
            end
        % executors
        else
            count_ex=count_ex+1;
            E1 = X(ind(randi([1,find(i==ind)])),:);
            E2 = X(ind(randi([1,find(i==ind)])),:);
            u = rand(1,D) > tr;
            ri = u.*random('Normal', zeros(1,D), fr*(ub-lb));
            if rand>v_crowd
                newE=E1+rand(1,D).*(E2-X(i,:))+ri;
            else
                newE=best_pos+rand(1,D).*(E2-X(i,:))+ri;
            end
            % evaluate
            flagub=newE>ub;
            flaglb=newE<lb;
            newE(flagub)=(X(i,flagub)+ub(flagub))/2;
            newE(flaglb)=(X(i,flaglb)+lb(flaglb))/2;
            newf = fobj(newE);
            if newf<=F(i)
                F(i)=newf;
                X(i,:)=newE; 
                if F(i)<=best_score
                    best_score=F(i);
                    best_pos=X(i,:);
                    count_c=count_c+1;
                end
            end
        end
    end
    
    t0 = 0.5*(1-iter/Max_iter);
    t00 = 1*(1-iter/Max_iter);
    epsilon = 1e-6;
    t1 = count_a/(count_a+count_b+count_c+epsilon);
    t2 = count_b/(count_a+count_b+count_c+epsilon);
    t3 = count_c/(count_a+count_b+count_c+epsilon);
    v_forward = tanh((past_f-best_score)/(0.0001*best_score));
    v_c = 1-v_crowd;
    v_s = v_c*v_forward;
    lambda = max(0.1,v_s);
    p12 = lambda*c_down*max(0,1-t1-t0);
    p21 = lambda*c_up*min(1,t1+t0);
    p23 = lambda*c_down*max(0,1-t1-t2-t00);
    p32 = lambda*c_up*min(1,t1+t2+t00);
    c1_new = c1 - c1*p12 + c2*p21;
    c2_new = c2 - c2*p21 - c2*p23 + c1*p12 + (1-c1-c2)*p32;
    c1 = max(0,c1_new);
    c2 = max(0,c2_new);
    
    past_f = best_score;
    history(iter,1) = best_score;
    cncc_history(iter,1) = v_crowd;
    cncc_history(iter,2) = count_pi;
    cncc_history(iter,3) = count_co;
    cncc_history(iter,4) = count_ex;
    cncc_history(iter,5) = count_a;
    cncc_history(iter,6) = count_b;
    cncc_history(iter,7) = count_c;
    if mod(iter, 500)==0
        %fprintf("ours, iter: %d, fitess error = %e\n",iter,best_score);
    end
end
end