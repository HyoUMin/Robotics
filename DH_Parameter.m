function [T, J] = DH_Parameter(theta, dir, dis, int)
    th1 = theta(1); 
    th2 = theta(2) - pi/2;
    th3 = theta(3) - pi; 
    th4 = theta(4); 
    th5 = theta(5); 
    th6 = theta(6);
    theta = [th1, th2, th3, th4, th5, th6];
    
    dir_ = dir;
    dis_ = dis;
    int_ = int;
    
    a = [0 2 0 0 0 0 ];
    d = [0 0.5 1 1 0 0 ];
    alpha = [-pi/2 0 pi/2 pi/2 -pi/2 0];
    
    % Robotics Toolbox의 Link 객체 생성
    L(1) = Link([0 d(1) a(1) alpha(1)]);
    L(2) = Link([0 d(2) a(2) alpha(2)]);
    L(3) = Link([0 d(3) a(3) alpha(3)]);
    L(4) = Link([0 d(4) a(4) alpha(4)]);
    L(5) = Link([0 d(5) a(5) alpha(5)]);
    L(6) = Link([0 d(6) a(6) alpha(6)]);
  
    % 로봇 생성
    robot = SerialLink(L);
    % 로봇의 이름 설정
    robot.name = 'TermProject';

    % 로봇의 각도 설정 및 플롯
    robot.plot(theta);
    
    T = robot.fkine(theta);
    T
    
    J = robot.jacob0(theta);
    J
  % 움직임을 위한 단계 수 정의
    numSteps = round(dis_ / int_);

% 초기 이동 벡터 설정
dx = [0; 0; 0; 0; 0; 0];

switch dir_
    case 'x'
        dx(1) = 1;
    case 'y'
        dx(2) = 1;
    case 'z'
        dx(3) = 1;
    otherwise
       return
end

% 지정된 방향으로 이동
fprintf('%s 방향으로 이동:\n', dir);

for i = 1:numSteps
    % 현재 관절 구성에서의 Jacobian 계산
    theta = [0, 0, 0, 0, 0, 0];
    
    J = robot.jacob0(theta);
    
    % 관절 각도의 변화를 계산
    dq = pinv(J) * dx;
    
    % 관절 각도 업데이트
    theta = theta + dq';
    
    % 이동 가능한 범위 내에 있는지 확인
    if abs(theta) > pi% 각 관절의 한계값을 설정 (예: 절대값이 π를 초과하는 경우)
        warning('이동 불가: 관절 범위를 초과했습니다. 이동을 중단합니다.');
        break;
    end
    
    % 새로운 관절 각도 출력 및 로봇 플롯 업데이트
    fprintf('%d: theta = [%s]\n', i, num2str(theta));
    fprintf('%d: End-Effector = [x: %f, y: %f, z: %f]\n', i, T.t(1), T.t(2), T.t(3));
    robot.plot(theta);
end

% 최종 관절 각도 출력
fprintf('\n최종 관절 각도: theta = [%s]\n', num2str(theta));
fprintf('\n최종 End-Effector = [x: %f, y: %f, z: %f]\n', T.t(1), T.t(2), T.t(3));

end