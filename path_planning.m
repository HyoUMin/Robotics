function [xd, yd, zd] = path_planning(t)
    % 정사각형의 한 변의 길이
    a = 1; 
    
    % 경로의 총 시간
    T = 10;
    % 각 구간의 시간
    stime = T / 4;
    
    % 현재 경로의 구간 결정
    if t <= stime
        % 첫 번째 구간 (0 <= t <= 2.5초)
        xd = -a/2 + a * (t / stime);
        yd = -a/2;
    elseif t <= 2 * stime
        % 두 번째 구간 (2.5초 < t <= 5초)
        xd = a/2;
        yd = -a/2 + a * ((t - stime) / stime);
    elseif t <= 3 * stime
        % 세 번째 구간 (5초 < t <= 7.5초)
        xd = a/2 - a * ((t - 2 * stime) / stime);
        yd = a/2;
    else
        % 네 번째 구간 (7.5초 < t <= 10초)
        xd = -a/2;
        yd = a/2 - a * ((t - 3 * stime) / stime);
    end
    
    % z축 
    zd = 0;
    
end
