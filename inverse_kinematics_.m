function [theta1, theta2] = inverse_kinematics_(xd, yd, zd)
    % 로봇 링크 정의
    L1 = Link('d', 0, 'a', 1, 'alpha', -pi/2);
    L2 = Link('d', 0, 'a', 1, 'alpha', 0);
    
    % 로봇 객체 생성
    robot = SerialLink([L1 L2], 'name', 'Robot');

    % 목표 위치 정의 (2D 평면에서 z는 무시됨)
    T = transl(xd, yd, 0);
    
    % 역기구학 계산
     q = robot.ikine(T);
    % 결과 추출
    theta1 = rad2deg(q(1));
    theta2 = rad2deg(q(2));

    % 결과 출력
    disp(['Theta1: ', num2str(theta1), ' degrees']);
    disp(['Theta2: ', num2str(theta2), ' degrees']);
end
