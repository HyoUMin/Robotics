function Forward_Kinematics(theta1, theta2)
    % 로봇 링크 정의
    L1 = Link('d', 0, 'a', 1, 'alpha', -pi/2);
    L2 = Link('d', 0, 'a', 1, 'alpha', 0);

    % 로봇 객체 생성
    robot = SerialLink([L1 L2], 'name', 'Robot');

    % 관절 각도 설정 (라디안으로 변환)
    q = deg2rad([theta1, theta2]);

    % Forward Kinematics 계산
    T1 = robot.A(1, q(1)); % 첫 번째 링크의 변환 행렬
    T2 = robot.A(2, q);    % 두 번째 링크의 변환 행렬

    % 각 Joint의 좌표 계산
    origin = [0; 0; 0];    % 원점 (Base)
    joint1 = T1.t;         % 첫 번째 Joint
    end_effector = T2.t;   % 엔드 이펙터 (팔 끝)

    % 좌표 출력
    disp('Joint and End-Effector Coordinates:');
    disp(['Origin: ', num2str(origin')]);
    disp(['Joint 1: ', num2str(joint1')]);
    disp(['End-Effector: ', num2str(end_effector')]);

    % 로봇 팔의 형태를 좌표 공간에 출력
    figure;
    robot.plot(q);
    title('Robot Arm');
end
